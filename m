From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.4.2 -> 3.5.1
Date: Tue, 27 Feb 2018 05:14:03 +0000
Message-ID: <35742.c368750007@nixpkgs.nixlore.dev>
In-Reply-To: <35742@nixpkgs.nixlore.dev>
References: <35742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35742#issuecomment-368750007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35742&attempt_id=9a92d21e-2bbf-47b9-b012-9275bae18786)

Partial log (click to expand)
```
shrinking /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1/lib/kid3/plugins/liboggflacmetadata.so
shrinking /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1/lib/kid3/plugins/libdiscogsimport.so
shrinking /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1/lib/kid3/plugins/libqmlcommand.so
shrinking /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1/lib/kid3/plugins/libfreedbimport.so
gzipping man pages under /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1/lib  /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1/bin 
patching script interpreter paths in /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1
checking for references to /tmp/nix-build-kid3-3.5.1.drv-0 in /nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1...
/nix/store/lnz0zqq75d7dpmaqj1g7i5yda4v12idl-kid3-3.5.1
```
