From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: notary: 0.5.1 -> 0.6.0
Date: Tue, 27 Mar 2018 21:44:02 +0000
Message-ID: <37941.c376685900@nixpkgs.nixlore.dev>
In-Reply-To: <37941@nixpkgs.nixlore.dev>
References: <37941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37941#issuecomment-376685900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37941&attempt_id=98600a36-0685-423c-ba71-d184a1bd7fb8)

Attempted: notary

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/06kiafv2j68jppg3kg22ls99qag3mmcv-notary-0.6.0-bin
shrinking /nix/store/06kiafv2j68jppg3kg22ls99qag3mmcv-notary-0.6.0-bin/bin/notary
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/06kiafv2j68jppg3kg22ls99qag3mmcv-notary-0.6.0-bin/bin
patching script interpreter paths in /nix/store/06kiafv2j68jppg3kg22ls99qag3mmcv-notary-0.6.0-bin
checking for references to /build in /nix/store/06kiafv2j68jppg3kg22ls99qag3mmcv-notary-0.6.0-bin...
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/06kiafv2j68jppg3kg22ls99qag3mmcv-notary-0.6.0-bin
```
