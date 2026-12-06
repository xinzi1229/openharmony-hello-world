@Entry
@Component
struct Index {
  @State message: string = '';

  build() {
    Column() {
      // 按钮点击后，这段文字才出现
      Text(this.message)
        .fontSize(40)
        .fontWeight(FontWeight.Bold)
        .fontColor('#182431')
        .height(80)

      Button('点击显示 Hello World')
        .fontSize(18)
        .height(48)
        .padding({ left: 24, right: 24 })
        .backgroundColor('#007DFF')
        .onClick(() => {
          this.message = 'Hello World';
        })
        .margin({ top: 24 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
