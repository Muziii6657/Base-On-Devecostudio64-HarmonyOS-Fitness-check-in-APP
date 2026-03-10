// ets/view-model/SettingViewModel.ets
import { Setting } from '../common/model/Setting';

// 初始化数据源
const settings: Setting[] = [
  new Setting($r('app.media.ic_general'), '首页'),
  new Setting($r('app.media.ic_setting'), '设置'),
  new Setting($r('app.media.app_icon'), '通知'),
  new Setting($r('app.media.ic_cry'), '消息'),
  new Setting($r('app.media.ic_cry'), '个人中心'),
  new Setting($r('app.media.ic_version'), '版本信息'),
  new Setting($r('app.media.ic_about'), '关于我们')
];

export default settings;