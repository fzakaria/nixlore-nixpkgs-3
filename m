From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mobile broadband in KDE 5 Connection Editor
Date: Fri, 21 Aug 2015 18:33:22 +0000
Message-ID: <9389.c133525553@nixpkgs.nixlore.dev>
In-Reply-To: <9389@nixpkgs.nixlore.dev>
References: <9389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9389#issuecomment-133525553
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this:

```
joelmo /nix/store/wcclw60dvx4vspavxcg4n9sm3xq2f8bs-plasma-nm-5.3.2/bin $ ./kde5-nm-connection-editor 
networkmanager-qt: Connections list
networkmanager-qt:   "/org/freedesktop/NetworkManager/Settings/0"
networkmanager-qt:   "/org/freedesktop/NetworkManager/Settings/1"
networkmanager-qt: Connections list
networkmanager-qt: Device list
networkmanager-qt:    "/org/freedesktop/NetworkManager/Devices/0"
networkmanager-qt:    "/org/freedesktop/NetworkManager/Devices/1"
networkmanager-qt:    "/org/freedesktop/NetworkManager/Devices/2"
Invalid service name "/org/kde/kde5-nm-connection-editor" using: "/org/kde/kde5nmconnectioneditor"
plasma-nm: Failed to enumerate BT adapters
kf5.kservice.sycoca: Trying to open ksycoca from "/home/joelmo/.cache/ksycoca5"
plasma-nm: Item  "LAN" : active connection state changed to  2
networkmanager-qt: void NetworkManager::NetworkManagerPrivate::propertiesChanged(const QVariantMap&) Unhandled property "Devices"
networkmanager-qt: "NetworkingEnabled" true
plasma-nm: NetworkManager state changed to  7
networkmanager-qt: "WimaxEnabled" true
networkmanager-qt: "WimaxHardwareEnabled" true
networkmanager-qt: "WirelessEnabled" false
networkmanager-qt: "WirelessHardwareEnabled" true
networkmanager-qt: "WwanEnabled" false
networkmanager-qt: "WwanHardwareEnabled" true
plasma-nm: Error opening providers file "/usr/share/mobile-broadband-provider-info/serviceproviders.xml"
```

I added the file to the path it requested and it works.
