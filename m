From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: 6.7.1 -> 6.8.2
Date: Fri, 20 Apr 2018 08:51:51 +0000
Message-ID: <39207.c383030792@nixpkgs.nixlore.dev>
In-Reply-To: <39207@nixpkgs.nixlore.dev>
References: <39207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39207#issuecomment-383030792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39207&attempt_id=1fdc9c6a-18e8-470e-8d87-17789a6f582c)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2/share/README.md
-- Installing: /nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2
shrinking /nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2/lib/libonig.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2/lib
patching script interpreter paths in /nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2
checking for references to /build in /nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2...
/nix/store/y093yayzpydalzxld9w9rbkqf0863xmd-onig-6.8.2
```
