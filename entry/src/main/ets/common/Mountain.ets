// common/Mountain.ets
export class Mountain {
  // 名山名称
  name: string;
  // 名山描述
  description: string;
  // 图片路径
  imagePath: string;

  constructor(name: string, description: string, imagePath: string) {
    this.name = name;
    this.description = description;
    this.imagePath = imagePath;
  }
}
