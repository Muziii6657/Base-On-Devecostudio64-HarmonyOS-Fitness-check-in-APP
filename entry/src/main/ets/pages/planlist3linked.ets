// index.ets
@Entry
@Component
struct FitnessApp {
  @State selectedTab: string = 'hot';
  @State isPersonalInfoDialogShow: boolean = false;
  @State gender: string = 'male';
  @State currentHeight: number = 170; // 修改属性名避免冲突
  @State currentWeight: number = 60;  // 修改属性名避免冲突

  build() {
    // 单一根节点
    Column() {
      // 顶部标题
      Row() {
        Image($r('app.media.1'))
          .width(120)
          .height(40)
          .objectFit(ImageFit.Contain)
        Blank()
        Image($r('app.media.member_icon'))
          .width(24)
          .height(24)
      }
      .width('100%')
      .padding(15)

      // 标签栏
      Row() {
        Text('近期热门')
          .fontSize(16)
          .fontColor(this.selectedTab === 'hot' ? '#FF5A5F' : '#666')
          .onClick(() => { this.selectedTab = 'hot'; })
          .margin({ right: 25 })

        Text('智能定制')
          .fontSize(16)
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
  }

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

  // 热门内容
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

  // 定制内容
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
}

// 个人信息弹窗组件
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