From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_fwupd:_1.0.1_=E2=86=92_1.0.4?=
Date: Wed, 14 Feb 2018 01:19:16 +0000
Message-ID: <32751.c365463373@nixpkgs.nixlore.dev>
In-Reply-To: <32751@nixpkgs.nixlore.dev>
References: <32751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32751#issuecomment-365463373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32751&attempt_id=e2be04eb-36c7-4e66-9439-e4c8918f19bd)

Partial log (click to expand)
```
shrinking /nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4/bin/.dfu-tool-wrapped
shrinking /nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4/libexec/fwupd/.fwupd-wrapped
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4/lib  /nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4/libexec  /nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4/bin
patching script interpreter paths in /nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4
checking for references to /build in /nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4...
/nix/store/dpbdn5kmfy9acg5x0kf5vpvgsp6rki4v-appstream-glib-0.7.6
/nix/store/s9hgjjb3id9wymbrcwrfmqx459k4lxbr-efivar-34
/nix/store/1445kl27ab084jb9w562b1bkxpc2yjzh-fwupd-1.0.4
/nix/store/n75ay4va22mw4g7bb364qzrfyj7bfcx4-gcab-1.1
```
