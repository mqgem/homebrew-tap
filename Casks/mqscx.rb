cask "mqscx" do                                                            
  version "10.0.0,2026-12-14"
  sha256 "3a3cae9f392fba6c0b2b4e69abdbbd2ee3c9dc315a1dda973c1eace2374c6f24"
  url "https://www.mqgem.com/mqscx_downloads/mqscx_mac.dmg?v=#{version.csv.second}"   
  name "MQGem Software MQSCX"
  desc "Extended MQSC administration tool for IBM MQ"
  homepage "https://www.mqgem.com/mqscx.html"
  depends_on arch: :arm64
  depends_on macos: :ventura                                            
  binary "mqscx"
  caveats <<~EOS
    By installing this software via Homebrew, you agree to the terms of the 
    MQGem Software License Agreement: 
        https://www.mqgem.com/eula/mqscx_licence_agreement.pdf
   
    Requires licence file from MQGem. Set MQGEML to reference your mqgem.lic file.

    mqscx requires the IBM MQ Toolkit for macOS to be installed.
    Before running mqscx, ensure you have initialized the MQ environment:
      . setmqenv -s
  EOS
end
