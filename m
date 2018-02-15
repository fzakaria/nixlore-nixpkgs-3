From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpc: init at version 20070122
Date: Thu, 15 Feb 2018 15:25:05 +0000
Message-ID: <34965.c365960523@nixpkgs.nixlore.dev>
In-Reply-To: <34965@nixpkgs.nixlore.dev>
References: <34965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34965#issuecomment-365960523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34965&attempt_id=4c8fa5fd-cce3-4017-8982-0a9d780e6c3d)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/58h0rcl7w872lbxcncywichh396bisgy-caprice32-02102017
shrinking /nix/store/58h0rcl7w872lbxcncywichh396bisgy-caprice32-02102017/bin/cap32
gzipping man pages under /nix/store/58h0rcl7w872lbxcncywichh396bisgy-caprice32-02102017/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/58h0rcl7w872lbxcncywichh396bisgy-caprice32-02102017/bin 
patching script interpreter paths in /nix/store/58h0rcl7w872lbxcncywichh396bisgy-caprice32-02102017
checking for references to /tmp/nix-build-caprice32-02102017.drv-0 in /nix/store/58h0rcl7w872lbxcncywichh396bisgy-caprice32-02102017...
/nix/store/58h0rcl7w872lbxcncywichh396bisgy-caprice32-02102017
/nix/store/1wcpchnrwcayrj0z7v1inziv8dc0aqjw-xcpc-20070122
```
