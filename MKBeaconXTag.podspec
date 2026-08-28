Pod::Spec.new do |s|
  s.name             = 'MKBeaconXTag'
  s.version          = '0.1.1'
  s.summary          = 'A short description of MKBeaconXTag.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/mokotechnology/MK-Tag-iOS'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'aadyx2007@163.com' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/mokotechnology/MK-Tag-iOS.git', :tag => s.version.to_s }
  s.ios.deployment_target = '14.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKBeaconXTag' => ['MKBeaconXTag/Assets/*.png']
  }
  
  # ========== ConnectManager 层 ==========
  s.subspec 'ConnectManager' do |ss|
    ss.source_files = 'MKBeaconXTag/Classes/ConnectManager/**/*.{h,m}'
    ss.dependency 'MKBeaconXTag/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKBeaconXTag/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'CTMediator'
  end
  
  # ========== SDK 层（对外提供，客户只需要这个）==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKBeaconXTag/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKBeaconXTag/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKBeaconXTag/Functions'
  end
  
  # ========== Functions 层（包含所有页面，客户不需要）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKBeaconXTag/Classes/Functions/**/*.{h,m}'
    
    ss.dependency 'MKBeaconXTag/SDK'
    ss.dependency 'MKBeaconXTag/CTMediator'
    ss.dependency 'MKBeaconXTag/ConnectManager'
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'MKBeaconXCustomUI'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
  end
  
end
