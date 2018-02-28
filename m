From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.94 -> 0.97
Date: Wed, 28 Feb 2018 02:01:02 +0000
Message-ID: <35908.c369094756@nixpkgs.nixlore.dev>
In-Reply-To: <35908@nixpkgs.nixlore.dev>
References: <35908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35908#issuecomment-369094756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35908&attempt_id=0c464d33-5e3a-4ddd-91ee-867dc17e20a9)

Partial log (click to expand)
```
shrinking /nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97/bin/wixl-heat
shrinking /nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97/bin/wixl
shrinking /nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97/lib/libmsi.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97/lib  /nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97/bin 
patching script interpreter paths in /nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97
/nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97/bin/msidiff: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97/bin/msidump: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-msitools-0.97.drv-0 in /nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97...
/nix/store/xmsjbixyip29vcxgh0wkhlvvb9zpbhz2-msitools-0.97
```
