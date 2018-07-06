From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Fri, 06 Jul 2018 07:46:46 +0000
Message-ID: <43087.c402955308@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-402955308
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the segfault currently happening on unstable:
```
nm-applet[6283]: double free or corruption (out)
systemd[2424]: network-manager-applet.service: Main process exited, code=killed, status=6/ABRT
systemd[2424]: network-manager-applet.service: Failed with result 'signal'.
NetworkManager[6829]: <error> [1530863104.5028] vpn-connection[0x1232480,d1c0d453-aef5-40ab-9bd1-22d436cb35e4,"olathoe",0]: Failed to request VPN secrets #3: No agents were available for this request.
```
