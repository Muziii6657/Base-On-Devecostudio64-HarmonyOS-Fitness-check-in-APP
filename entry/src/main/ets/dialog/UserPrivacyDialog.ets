@Preview
@CustomDialog
//使用 base/string.json 存放原始文本，其他语言文件夹只存放翻译
//需要在 zh_CN/string.json 和 en_US/string.json
//export default 导出
export default struct UserPrivacyDialog {
  controller: CustomDialogController = new CustomDialogController({builder: ''})
  cancel: Function = () => {}
  confirm: Function = () => {}
  build() {
    Column({space: 10}) {
      Text($r('app.string.welcome_title'))
        .fontSize(20)
        .fontWeight(FontWeight.Bolder)
        .margin({top: 8, bottom: 5})
      Text() {
        Span($r('app.string.welcome_span_one'))
      }
      Text() {
        Span($r('app.string.welcome_span_two'))
        Span($r('app.string.personal_privacy_protocol'))
          .fontColor($r('app.color.privacy_color'))
        Span($r('app.string.welcome_span_three'))
        Span($r('app.string.user_protocol'))
          .fontColor($r('app.color.privacy_color'))
        Span($r('app.string.welcome_span_four'))
      }
      //text中创建多个span组件实现不同颜色字体效果，起到强调作用

      Text() {
        Span($r('app.string.welcome_span_end'))
      }
      Button('同意')
        .fontColor(Color.White)
        .backgroundColor("#ff06ae27")
        .width(150)
        .onClick(() => {
          this.confirm()
          this.controller.close()
        })
      Button('不同意')
        .fontColor("#d09d9d9d")
        .backgroundColor("#412ef550")
        .width(150)
        .onClick(() => {
          this.cancel()
          this.controller.close()
        })
    }
    .width('80%')
    .height('75%')
  }
}