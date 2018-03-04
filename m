From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: enable ssh agent sockets
Date: Sun, 04 Mar 2018 20:04:37 +0000
Message-ID: <36307.c370259174@nixpkgs.nixlore.dev>
In-Reply-To: <36307@nixpkgs.nixlore.dev>
References: <36307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36307#issuecomment-370259174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36307&attempt_id=8d664899-86c2-4b49-b61e-4df88e7969a5)

Partial log (click to expand)
```
shrinking /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0/bin/keepassxc-cli
shrinking /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0/bin/keepassxc-proxy
shrinking /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0/bin/keepassxc
gzipping man pages under /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0/lib  /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0/bin
patching script interpreter paths in /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0
checking for references to /build in /nix/store/ldp9djck0isa889kic4m59v3fa9hi4z4-keepassxc-2.3.0...
postPatchMkspecs
postPatchMkspecs
```
