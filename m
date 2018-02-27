From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.6 -> 2.4.8
Date: Tue, 27 Feb 2018 03:26:54 +0000
Message-ID: <35720.c368735083@nixpkgs.nixlore.dev>
In-Reply-To: <35720@nixpkgs.nixlore.dev>
References: <35720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35720#issuecomment-368735083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35720&attempt_id=9b1be157-4d4d-4e2a-9e80-d6dfe3f7cd68)

Partial log (click to expand)
```
'igv.command' -> '/nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8/share/igv.command'
'igv.jar' -> '/nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8/share/igv.jar'
'igv.sh' -> '/nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8/share/igv.sh'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8/bin
patching script interpreter paths in /nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8
/nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/gri7d71wa30j70by6ss4011kgmid19f8-igv-2.4.8
```
