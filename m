From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.3.0 -> 2.3.1
Date: Sat, 10 Mar 2018 11:42:40 +0000
Message-ID: <36745.c372023608@nixpkgs.nixlore.dev>
In-Reply-To: <36745@nixpkgs.nixlore.dev>
References: <36745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36745#issuecomment-372023608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36745&attempt_id=0b2aa802-ab90-4952-a341-ed4cf4cd2ecb)

Partial log (click to expand)
```
shrinking /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1/bin/keepassxc-cli
shrinking /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1/bin/keepassxc-proxy
shrinking /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1/bin/keepassxc
gzipping man pages under /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1/lib  /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1/bin
patching script interpreter paths in /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1
checking for references to /build in /nix/store/5frk0bpx1fbllbzkplzknwdji95m7rli-keepassxc-2.3.1...
postPatchMkspecs
postPatchMkspecs
```
