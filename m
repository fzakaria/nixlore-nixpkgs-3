From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager and OpenVPN not working together
Date: Mon, 11 Aug 2014 13:07:27 +0000
Message-ID: <3539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3539
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With [this NixOS configuration](https://github.com/seagreen/vivaine/tree/vpn), when I run the command:

`nmcli con up id my_vpn_id`

I get this error:

`Error: Connection activation failed: The VPN service 'org.freedesktop.NetworkManager.openvpn' was not installed.`

I'm looking into the openvpn package documentation in case I made an error setting it up, but if not there may be a problem with openvpn.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3539
