From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thefuck: 3.25 -> 3.26
Date: Thu, 26 Apr 2018 04:54:34 +0000
Message-ID: <39520.c384512749@nixpkgs.nixlore.dev>
In-Reply-To: <39520@nixpkgs.nixlore.dev>
References: <39520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39520#issuecomment-384512749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39520&attempt_id=1582b3ee-0ffd-4dae-858e-8b4a7d34be77)

Attempted: thefuck

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26/lib  /nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26/bin
patching script interpreter paths in /nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26
checking for references to /build in /nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26...
wrapping `/nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26/bin/thefuck'...
wrapping `/nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26/bin/fuck'...
/nix/store/i35v7n7bammbzqf4dk0ki61d7kk7chq1-thefuck-3.26
```
