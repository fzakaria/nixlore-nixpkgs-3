From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: 4.1.1 -> 4.1.2
Date: Fri, 06 Jul 2018 14:42:47 +0000
Message-ID: <43117.c403054752@nixpkgs.nixlore.dev>
In-Reply-To: <43117@nixpkgs.nixlore.dev>
References: <43117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43117#issuecomment-403054752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43117&attempt_id=ea39afd3-fcac-47d4-b01d-af0a340a8cf4)

Attempted: mattermost-desktop

Partial log (click to expand)
```
100 57.7M  100 57.7M    0     0  5500k      0  0:00:10  0:00:10 --:--:-- 6102k
building '/nix/store/s5ylrrzdygv4pyij3ksy80n9j456yf27-mattermost-desktop-4.1.2.drv'...
unpacking sources
unpacking source archive /nix/store/83fqk3c8bqvpcmckbg2bx208al1b0hvq-mattermost-desktop-4.1.2-linux-x64.tar.gz
source root is mattermost-desktop-4.1.2
setting SOURCE_DATE_EPOCH to timestamp 1527169081 of file mattermost-desktop-4.1.2/resources/app.asar
installing
patching script interpreter paths in /nix/store/3salfrkj1kchzbiy23aqyk3mrxpwcpr4-mattermost-desktop-4.1.2/create_desktop_file.sh
/nix/store/3salfrkj1kchzbiy23aqyk3mrxpwcpr4-mattermost-desktop-4.1.2/create_desktop_file.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/3salfrkj1kchzbiy23aqyk3mrxpwcpr4-mattermost-desktop-4.1.2
```
