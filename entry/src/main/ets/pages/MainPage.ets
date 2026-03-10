// pages/MainPage.ets
import HomeContent from '../view/home/HomeContent'
import prompt from '@ohos.prompt';
import router from '@ohos.router';
import AchievementContent from '../view/achievement/AchievementContent'
/**
 * Main page
 */
@Entry
@Component
struct MainPage {
  @State currentIndex: number = 0;
  private tabsController: TabsController = new TabsController();
  private swiperController: SwiperController = new SwiperController();
  @State isRefreshing: boolean = true

  @State isDialogOpen: boolean = false;
  @State currentSettingItem: any = null;
  @State expandedItem: string = ''; // 记录当前展开的项

  //底部导航
  @State pictures: any[] = [
    { Simg:$r('app.media.fig1')},
    { Simg:$r('app.media.fig2')},
    { Simg:$r('app.media.fig3')},
    { Simg:$r('app.media.fig4')}
  ]
  @State showDialog: boolean = false;
  @State currentSetting: any = null;

  //项目计划begin
  @State selectedTab: string = 'hot';
  @State isPersonalInfoDialogShow: boolean = false;
  @State gender: string = 'male';
  @State currentHeight: number = 170; // 修改属性名避免冲突
  @State currentWeight: number = 60;  // 修改属性名避免冲突


  //个人设置页
  @State setItems: any[] = [
    {title:'推送通知', img:$r('app.media.news'), options: ['全部开启', '仅重要通知', '关闭'], selected: 0, displayText: '全部开启'},
    {title:'数据管理', img:$r('app.media.data'), options: ['自动同步', '仅WiFi同步', '手动同步'], selected: 0, displayText: '自动同步'},
    {title:'菜单设置', img:$r('app.media.menu'), options: ['默认布局', '紧凑布局', '自定义布局'], selected: 0, displayText: '默认布局'},
    {title:'关于', img:$r('app.media.about'), options: ['检查更新', '版本信息', '使用说明'], selected: 0, displayText: '检查更新'},
    {title:'清除缓存', img:$r('app.media.storage'), options: ['清除图片缓存', '清除数据缓存', '清除全部缓存'], selected: 0, displayText: '清除图片缓存'},
    {title:'隐私协议', img:$r('app.media.privacy'), options: ['查看协议', '修改设置', '导出数据'], selected: 0, displayText: '查看协议'}
  ]

  @Builder TabBuilder(title: string, index: number, selectedImg: Resource, normalImg: Resource) {
    Column() {
      Image(this.currentIndex === index ? selectedImg : normalImg)
        .width(25)
        .height(25)
      Text(title)
        .margin({ top: 4 })
        .fontSize(10)
        .fontColor(this.currentIndex === index ? '#1698CE' : '#6B6B6B')
    }
    .justifyContent(FlexAlign.Center)
    .height(56)
    .width('100%')
    .onClick(() => {
      this.currentIndex = index;
      this.tabsController.changeIndex(this.currentIndex);
    })
  }

  @Builder settingCell(sI) {
    Row() {
      Row({ space: 12 }) {
        Image(sI.img)
          .width(22)
          .height(22)
        Text(sI.title)
          .fontSize(16)
      }

      if (sI.options) {
        Row() {
          Text(sI.displayText)
            .fontSize(14)
            .fontColor('#333333')
          Text('▼')
            .fontSize(12)
            .fontColor('#666666')
            .margin({ left: 4 })
        }
        .width(120)
        .height(32)
        .backgroundColor('#F5F5F5')
        .borderRadius(4)
        .padding({ left: 8, right: 8 })
        .justifyContent(FlexAlign.SpaceBetween)
        .alignItems(VerticalAlign.Center)
        .onClick(() => {
          this.currentSetting = sI;
          this.showDialog = true;
        })
      } else {
        Image($r('app.media.right_grey'))
          .width(12)
          .height(24)
      }
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .width('100%')
    .padding({
      left: 8,
      right: 22
    })
  }
//4
  @Builder OptionDialog() {
    if (this.showDialog && this.currentSetting) {
      Column() {
        Column() {
          // 标题栏
          Row() {
            Text(this.currentSetting.title)
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
            Blank()
            Text('×')
              .fontSize(24)
              .fontColor('#666666')
              .width(24)
              .height(24)
              .textAlign(TextAlign.Center)
              .onClick(() => {
                this.showDialog = false;
              })
          }
          .width('100%')
          .padding(16)
          .border({ width: { bottom: 1 }, color: '#E5E5E5' })

          // 选项列表
          List() {
            ForEach(this.currentSetting.options, (option: string, index: number) => {
              ListItem() {
                Row() {
                  Text(option)
                    .fontSize(16)
                    .fontColor(index === this.currentSetting.selected ? '#1698CE' : '#333333')
                  if (index === this.currentSetting.selected) {
                    Text('✓')
                      .fontSize(16)
                      .fontColor('#1698CE')
                      .margin({ left: 8 })
                  }
                }
                .width('100%')
                .height(56)
                .padding({ left: 16, right: 16 })
                .backgroundColor(index === this.currentSetting.selected ? '#F0F9FF' : Color.White)
                .onClick(() => {
                  // 根据不同的选项执行相应的操作
                  switch(this.currentSetting.title) {
                    case '推送通知':
                      this.handleNotificationChange(index);
                      break;
                    case '数据管理':
                      this.handleDataSyncChange(index);
                      break;
                    case '菜单设置':
                      this.handleMenuLayoutChange(index);
                      break;
                    case '关于':
                      this.handleAboutOption(index);
                      break;
                    case '清除缓存':
                      this.handleCacheClear(index);
                      break;
                    case '隐私协议':
                      this.handlePrivacyOption(index);
                      break;
                  }
                  this.showDialog = false;
                })
              }
            })
          }
          .width('100%')
          .divider({
            strokeWidth: 0.5,
            color: '#E5E5E5',
            startMargin: 16,
            endMargin: 16
          })
        }
        .width('100%')
        .backgroundColor(Color.White)
        .borderRadius({ topLeft: 16, topRight: 16 })
      }
      .width('100%')
      .position({ x: 0, y: '100%' })
      .translate({ y: -400 })
      .backgroundColor('#00000080')
      .onClick(() => {
        this.showDialog = false;
      })
    }
  }

  // 更新设置项的方法
  private updateSettingItem(index: number, newSelected: number) {
    let newItems = [...this.setItems];
    newItems[index] = {
      ...newItems[index],
      selected: newSelected,
      displayText: newItems[index].options[newSelected]
    };
    this.setItems = newItems;
  }

  // 处理推送通知选项变化
  private handleNotificationChange(index: number) {
    this.updateSettingItem(0, index);
    switch(index) {
      case 0:
        prompt.showToast({ message: '已开启全部通知' });
        break;
      case 1:
        prompt.showToast({ message: '仅接收重要通知' });
        break;
      case 2:
        prompt.showToast({ message: '已关闭通知' });
        break;
    }
  }

  // 处理数据同步选项变化
  private handleDataSyncChange(index: number) {
    this.updateSettingItem(1, index);
    switch(index) {
      case 0:
        prompt.showToast({ message: '已设置为自动同步' });
        break;
      case 1:
        prompt.showToast({ message: '已设置为仅WiFi同步' });
        break;
      case 2:
        prompt.showToast({ message: '已设置为手动同步' });
        break;
    }
  }

  // 处理菜单布局选项变化
  private handleMenuLayoutChange(index: number) {
    this.updateSettingItem(2, index);
    switch(index) {
      case 0:
        prompt.showToast({ message: '已切换为默认布局' });
        break;
      case 1:
        prompt.showToast({ message: '已切换为紧凑布局' });
        break;
      case 2:
        prompt.showToast({ message: '已切换为自定义布局' });
        break;
    }
  }

  // 处理关于选项
  private handleAboutOption(index: number) {
    this.updateSettingItem(3, index);
    switch(index) {
      case 0:
        prompt.showToast({ message: '正在检查更新...' });
        break;
      case 1:
        prompt.showToast({ message: '当前版本：1.0.0' });
        break;
      case 2:
        prompt.showToast({ message: '正在打开使用说明...' });
        break;
    }
  }

  // 处理缓存清除选项
  private handleCacheClear(index: number) {
    this.updateSettingItem(4, index);
    switch(index) {
      case 0:
        prompt.showToast({ message: '正在清除图片缓存...' });
        break;
      case 1:
        prompt.showToast({ message: '正在清除数据缓存...' });
        break;
      case 2:
        prompt.showToast({ message: '正在清除全部缓存...' });
        break;
    }
  }

  // 处理隐私协议选项
  private handlePrivacyOption(index: number) {
    this.updateSettingItem(5, index);
    switch(index) {
      case 0:
        prompt.showToast({ message: '正在打开隐私协议...' });
        break;
      case 1:
        prompt.showToast({ message: '正在打开隐私设置...' });
        break;
      case 2:
        prompt.showToast({ message: '正在导出数据...' });
        break;
    }
  }

  build() {
    Stack() {
      Tabs({
        barPosition: BarPosition.End,
        controller: this.tabsController
      }) {

        //1
        TabContent() {

            Column(){
              //主页

              HomeContent()

            }

        }
        // .padding({ left: 12, right: 12 })
        .backgroundColor('#F1F3F5')
        .tabBar(this.TabBuilder('首页', 0,
          $r('app.media.home_selected'), $r('app.media.home_normal')))


        //2
        TabContent() {
          Column(){
           AchievementContent({isRefreshing: $isRefreshing})
          }
        }
        // .padding({ left: 12, right: 12 })
        .backgroundColor('#F1F3F5')
        .tabBar(this.TabBuilder('成就', 1,
          $r('app.media.mine_selected'), $r('app.media.mine_normal')))


        //项目计划begin
        TabContent() {
          Scroll() {

            Column() {
              // 顶部标题
              Row() {

              }
              .width('100%')
              .padding(10)

              // 标签栏
              Row() {
                Text('近期热门')
                  .fontSize(25)
                  .fontColor(this.selectedTab === 'hot' ? '#FF5A5F' : '#666')
                  .onClick(() => { this.selectedTab = 'hot'; })
                  .margin({ right: 25 })

                Text('智能定制')
                  .fontSize(25)
                  .fontColor(this.selectedTab === 'custom' ? '#FF5A5F' : '#666')
                  .onClick(() => { this.selectedTab = 'custom'; })
              }
              .margin({ bottom: 15 })

              Divider()
                .strokeWidth(1)
                .color('#F0F0F0')

              // 内容区域
              this.buildContent()
            }
            .width('100%')
            .height('100%')
            .backgroundColor('#F5F5F5')
            //项目计划end
          }
          .height('100%')
        }
        .padding({ left: 12, right: 12 })
        .backgroundColor('#F1F3F5')
        .tabBar(this.TabBuilder('计划项目', 2,
          $r('app.media.mine_selected'), $r('app.media.mine_normal')))


        //个人中心begin
        TabContent() {
          Scroll() {
            Column({ space: 12 }) {

              Row() {
                Image($r('app.media.account'))
                  .width(48)
                  .height(48)
                Column() {
                  Text('Mr.Ciallo')
                    .fontSize(20)
                  Text('1145140721@qq.com')
                    .fontSize(12)
                    .margin({ top: 4 })
                }
                .alignItems(HorizontalAlign.Start)
                .margin({ left: 24 })
              }
              .margin({ top: 24 })
              .alignItems(VerticalAlign.Center)
              .width('100%')
              .height(96)
              .backgroundColor(Color.White)
              .padding({ left: 24 })
              .borderRadius(16)

              List() {
                ForEach(this.setItems, (sI) => {
                  ListItem() {
                    this.settingCell(sI)
                  }
                  .height(48)
                })
              }
              .backgroundColor(Color.White)
              .width('100%')
              .height('42%')
              .divider({
                strokeWidth: 0.25,
                color: Color.Grey,
                startMargin: 42,
                endMargin: 24
              })
              .borderRadius(16)
              .padding({ top: 4, bottom: 4 })

              Blank()

              Button('退出登录', { type: ButtonType.Capsule })
                .width('90%')
                .height(40)
                .fontSize(16)
                .fontColor('#FA2A2D')
                .fontWeight(FontWeight.Medium)
                .backgroundColor('#E5E8EA')
                .margin({ bottom: 55})
                .onClick(() => {
                  AlertDialog.show({
                    title:'提示消息',
                    message: '确定退出登录吗？',
                    offset:{ dx:0, dy: -20},
                    alignment: DialogAlignment.Bottom,
                    gridCount:4,
                    autoCancel:true,
                    primaryButton:{
                      value:'取消',
                      action:() => {
                        //取消操作
                      }
                    },
                    secondaryButton:{
                      value:'确定',
                      action:() => {
                        router.back({ url: 'pages/LoginPage'})
                      }
                    },
                    cancel:() => {
                      //取消操作
                    }
                  })
                })
            }
            .height('100%')
          }
        }
        .padding({ left: 12, right: 12 })
        .backgroundColor('#F1F3F5')
        .tabBar(this.TabBuilder('我的', 3,
          $r('app.media.mine_selected'), $r('app.media.mine_normal')))
      }
      .width('100%')
      .backgroundColor(Color.White)
      .barHeight(56)
      .barMode(BarMode.Fixed)
      .onChange((index: number) => {
        this.currentIndex = index;
      })

      this.OptionDialog()
    }
    .width('100%')
    .height('100%')
  }


  //项目计划-3
  // 内容区域构建（分离方法保持结构清晰）
  @Builder
  buildContent() {
    Column() {
      if (this.selectedTab === 'hot') {
        this.buildHotContent()
      } else {
        this.buildCustomContent()
      }

      // 项目计划
      // Text('项目计划')
      //   .fontSize(18)
      //   .fontWeight(FontWeight.Bold)
      //   .margin({ top: 30, bottom: 20 })
      //   .width('100%')
      //   .textAlign(TextAlign.Center)
    }
  }

  // 热门内容-3
  @Builder
  buildHotContent() {
    Column() {
      // 大体重课程
      Row() {
        Image($r('app.media.course1'))
          .width(80)
          .height(80)
          .borderRadius(8)
        Column() {
          Text('大体重·全身训练')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
          Text('零基础 不伤膝盖 巨暴汗')
            .fontSize(12)
            .fontColor('#666')
            .margin({ top: 5 })
        }
        .margin({ left: 10 })
      }
      .width('100%')
      .padding(10)
      .backgroundColor('#FFF')
      .borderRadius(8)
      .margin({ bottom: 10 })

      // 学生专属课程
      Row() {
        Image($r('app.media.course2'))
          .width(80)
          .height(80)
          .borderRadius(8)
        Column() {
          Text('学生专属·瘦身计划')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
          Text('学生党减肥必选')
            .fontSize(12)
            .fontColor('#666')
            .margin({ top: 5 })
        }
        .margin({ left: 10 })
      }
      .width('100%')
      .padding(10)
      .backgroundColor('#FFF')
      .borderRadius(8)
      .margin({ bottom: 10 })

      // 告别肚腩计划
      Row() {
        Image($r('app.media.3'))
          .width(80)
          .height(80)
          .borderRadius(8)
        Column() {
          Text('告别肚腩计划')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
          Text('减掉啤酒肚和内脏脂肪 · 782万人练过')
            .fontSize(12)
            .fontColor('#666')
            .margin({ top: 5 })
        }
        .margin({ left: 10 })
      }
      .width('100%')
      .padding(10)
      .backgroundColor('#FFF')
      .borderRadius(8)
    }
  }

  // 定制内容-3
  @Builder
  buildCustomContent() {
    Column() {
      // 个人信息选择
      Row() {
        Text('智能定制计划')
          .fontSize(14)
          .padding(8)
          .backgroundColor('#F5F5F5')
          .borderRadius(15)

        Text('<性别，身高，体重>')
          .fontSize(14)
          .padding(8)
          .backgroundColor('#F5F5F5')
          .borderRadius(15)
          .onClick(() => {
            this.isPersonalInfoDialogShow = true;
          })
          .margin({ left: 10 })
      }
      .margin({ bottom: 15 })

      // 目标筛选
      Row() {
        Text('部位')
          .fontSize(14)
          .padding(8)
          .backgroundColor('#F5F5F5')
          .borderRadius(15)

        Text('难度')
          .fontSize(14)
          .padding(8)
          .backgroundColor('#F5F5F5')
          .borderRadius(15)
          .margin({ left: 10 })

        Text('适合人群')
          .fontSize(14)
          .padding(8)
          .backgroundColor('#F5F5F5')
          .borderRadius(15)
          .margin({ left: 10 })
      }
      .margin({ bottom: 20 })

      // 会员专属
      Column() {
        // Row() {
        //   Image($r('app.media.vip_icon'))
        //     .width(20)
        //     .height(20)
        //   Text('会员')
        //     .fontSize(16)
        //     .fontWeight(FontWeight.Bold)
        //     .margin({ left: 5 })
        // }

        Text('***会员专属AI生成计划***')
          .fontSize(16)
          .fontColor('#FF9500')
          .margin({ top: 10 })

        // 个性定制训练计划
        Row() {
          Image($r('app.media.4'))
            .width(80)
            .height(80)
            .borderRadius(8)
          Column() {
            Text('个性定制训练计划')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
            Text('1分钟问卷评估 · 1,781万人练过')
              .fontSize(12)
              .fontColor('#666')
              .margin({ top: 5 })
          }
          .margin({ left: 10 })
        }
        .width('100%')
        .padding(10)
        .backgroundColor('#FFF8E6')
        .borderRadius(8)
        .margin({ top: 10 })
      }
      if (this.isPersonalInfoDialogShow) {
        PersonalInfoDialog({
          gender: this.gender,
          dialogHeight: this.currentHeight,
          dialogWeight: this.currentWeight,
          onConfirm: (gender: string, height: number, weight: number) => {
            this.gender = gender;
            this.currentHeight = height;
            this.currentWeight = weight;
            this.isPersonalInfoDialogShow = false;
          },
          onCancel: () => {
            this.isPersonalInfoDialogShow = false;
          }
        })
      }
    }

  }

  //
}//struct mainpage


// 个人信息弹窗组件 wyf，wxl 项目计划部分-3
@Component
struct PersonalInfoDialog {
  private gender: string = 'male';
  private dialogHeight: number = 170; // 修改属性名避免冲突
  private dialogWeight: number = 60;  // 修改属性名避免冲突
  private onConfirm: (gender: string, height: number, weight: number) => void = () => {};
  private onCancel: () => void = () => {};

  @State private tempGender: string = this.gender;
  @State private tempHeight: number = this.dialogHeight;
  @State private tempWeight: number = this.dialogWeight;

  build() {
    // 单一根节点
    Column() {
      Text('个人信息')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      // 性别选择
      Column() {
        Text('性别')
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 5 })

        Row() {
          Radio({ value: 'male', group: 'gender' })
            .checked(this.tempGender === 'male')
            .onChange((isChecked: boolean) => {
              if (isChecked) this.tempGender = 'male';
            })
          Text('男').margin({ left: 5 })
        }
        .margin({ bottom: 5 })

        Row() {
          Radio({ value: 'female', group: 'gender' })
            .checked(this.tempGender === 'female')
            .onChange((isChecked: boolean) => {
              if (isChecked) this.tempGender = 'female';
            })
          Text('女').margin({ left: 5 })
        }
      }
      .margin({ bottom: 20 })

      // 身高选择
      Column() {
        Text('身高(cm)')
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 5 })

        Slider({
          value: this.tempHeight,
          min: 140,
          max: 220,
          step: 1,
          style: SliderStyle.OutSet
        })
          .onChange((value: number) => {
            this.tempHeight = value;
          })
          .width('100%')

        Text(this.tempHeight.toString())
          .fontSize(16)
          .margin({ top: 5 })
      }
      .margin({ bottom: 20 })

      // 体重选择
      Column() {
        Text('体重(kg)')
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 5 })

        Slider({
          value: this.tempWeight,
          min: 40,
          max: 120,
          step: 1,
          style: SliderStyle.OutSet
        })
          .onChange((value: number) => {
            this.tempWeight = value;
          })
          .width('100%')

        Text(this.tempWeight.toString())
          .fontSize(16)
          .margin({ top: 5 })
      }
      .margin({ bottom: 20 })

      // 按钮
      Row() {
        Button('取消')
          .width('45%')
          .height(40)
          .backgroundColor('#F0F0F0')
          .fontColor('#666')
          .onClick(() => {
            this.onCancel();
          })

        Button('确定')
          .width('45%')
          .height(40)
          .backgroundColor('#FF5A5F')
          .fontColor(Color.White)
          .margin({ left: 10 })
          .onClick(() => {
            this.onConfirm(this.tempGender, this.tempHeight, this.tempWeight);
          })
      }
      .width('100%')
    }
    .width('80%')
    .padding(20)
    .backgroundColor(Color.White)
    .borderRadius(10)
  }
}