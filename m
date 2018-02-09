From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figlet: simplify, enable tests, fix for cross and musl
Date: Fri, 09 Feb 2018 19:27:24 +0000
Message-ID: <34776.c364536117@nixpkgs.nixlore.dev>
In-Reply-To: <34776@nixpkgs.nixlore.dev>
References: <34776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34776#issuecomment-364536117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34776&attempt_id=2c80c508-a2cc-428e-a3a0-0ec889d49fd6)

Partial log (click to expand)
```
shrinking /nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5/bin/chkfont
shrinking /nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5/bin/figlet
gzipping man pages under /nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5/bin 
patching script interpreter paths in /nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5
/nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5/bin/figlist: interpreter directive changed from "/bin/sh -" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh -"
/nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5/bin/showfigfonts: interpreter directive changed from "/bin/sh -" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh -"
checking for references to /tmp/nix-build-figlet-2.2.5.drv-0 in /nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5...
/nix/store/j45p7ifxr64s38zmrdv1icx7fs2b9y14-figlet-2.2.5
```
