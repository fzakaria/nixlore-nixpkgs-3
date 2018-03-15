From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: 4.7 -> 4.8
Date: Thu, 15 Mar 2018 13:43:16 +0000
Message-ID: <37107.c373379795@nixpkgs.nixlore.dev>
In-Reply-To: <37107@nixpkgs.nixlore.dev>
References: <37107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37107#issuecomment-373379795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37107&attempt_id=d95b3db8-acf3-44cb-a9d4-8f1b842c222c)

Attempted: dmenu

Partial log (click to expand)
```
shrinking /nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8/bin/dmenu
shrinking /nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8/bin/stest
gzipping man pages under /nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8/bin 
patching script interpreter paths in /nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8
/nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8/bin/dmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8/bin/dmenu_path: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-dmenu-4.8.drv-0 in /nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8...
/nix/store/ffgrn97v6pq7888kilg9q56jw7vyiswb-dmenu-4.8
```
