From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: 6.6.1 -> 6.7.1
Date: Wed, 21 Mar 2018 06:02:10 +0000
Message-ID: <37534.c374840822@nixpkgs.nixlore.dev>
In-Reply-To: <37534@nixpkgs.nixlore.dev>
References: <37534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37534#issuecomment-374840822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37534&attempt_id=a99c3916-b2f0-40f1-99e9-3770b80f3758)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1/share/onig/README.md
-- Installing: /nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1
shrinking /nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1/lib/libonig.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1/lib
patching script interpreter paths in /nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1
checking for references to /build in /nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1...
/nix/store/v0my15prhm4yagq4a5nf51g2zi1z9ihp-onig-6.7.1
```
