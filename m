From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 15:25:51 +0000
Message-ID: <40391.c388562533@nixpkgs.nixlore.dev>
In-Reply-To: <40391@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#issuecomment-388562533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40391&attempt_id=b5eed879-0a62-4743-bc28-9f0e889a3b92)

Attempted: truffleHog

Partial log (click to expand)
```
Installing collected packages: truffleHog
Successfully installed truffleHog-2.0.91
/build/truffleHog-2.0.91
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/biz06ll6li8alshxhmy05442qw0xnfp4-truffleHog-2.0.91
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/biz06ll6li8alshxhmy05442qw0xnfp4-truffleHog-2.0.91/lib  /nix/store/biz06ll6li8alshxhmy05442qw0xnfp4-truffleHog-2.0.91/bin
patching script interpreter paths in /nix/store/biz06ll6li8alshxhmy05442qw0xnfp4-truffleHog-2.0.91
checking for references to /build in /nix/store/biz06ll6li8alshxhmy05442qw0xnfp4-truffleHog-2.0.91...
wrapping `/nix/store/biz06ll6li8alshxhmy05442qw0xnfp4-truffleHog-2.0.91/bin/trufflehog'...
```
