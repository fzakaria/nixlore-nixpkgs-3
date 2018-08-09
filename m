From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.2 -> 5.13.4
Date: Thu, 09 Aug 2018 21:48:00 +0000
Message-ID: <44643.c411908420@nixpkgs.nixlore.dev>
In-Reply-To: <44643@nixpkgs.nixlore.dev>
References: <44643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44643#issuecomment-411908420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44643&attempt_id=a0e79b95-354d-42c3-ac07-3de6ce85a345)

Attempted: plasma-desktop, sddm-kcm

Partial log (click to expand)
```
shrinking /nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4/lib/libkdeinit5_kaccess.so
shrinking /nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4/lib/libkfontinstui.so.5.13.4
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4/lib  /nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4/bin 
patching script interpreter paths in /nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4
/nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4/bin/krdb: interpreter directive changed from " /bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4/lib/libexec/fontinst_x11: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-plasma-desktop-5.13.4.drv-0 in /nix/store/hcr4dzfax84k44zss94qadq9n3hb4g1z-plasma-desktop-5.13.4...
postPatchMkspecs
postPatchMkspecs
```
