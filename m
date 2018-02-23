From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaps: 0.5.1 -> 0.9.0
Date: Fri, 23 Feb 2018 03:08:32 +0000
Message-ID: <35368.c367896561@nixpkgs.nixlore.dev>
In-Reply-To: <35368@nixpkgs.nixlore.dev>
References: <35368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35368#issuecomment-367896561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35368&attempt_id=fd5f9be6-6962-4e8d-97cf-89e55cfa9f21)

Partial log (click to expand)
```
shrinking /nix/store/ciij20ryc9va31rslp2hmbp754ya9qfz-leaps-0.9.0-bin/bin/leaps
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ciij20ryc9va31rslp2hmbp754ya9qfz-leaps-0.9.0-bin/bin 
patching script interpreter paths in /nix/store/ciij20ryc9va31rslp2hmbp754ya9qfz-leaps-0.9.0-bin
checking for references to /tmp/nix-build-leaps-0.9.0.drv-0 in /nix/store/ciij20ryc9va31rslp2hmbp754ya9qfz-leaps-0.9.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/57x90f79i3l7x4lgbrc8vqwgc87aa9jv-leaps-0.9.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/57x90f79i3l7x4lgbrc8vqwgc87aa9jv-leaps-0.9.0
checking for references to /tmp/nix-build-leaps-0.9.0.drv-0 in /nix/store/57x90f79i3l7x4lgbrc8vqwgc87aa9jv-leaps-0.9.0...
/nix/store/ciij20ryc9va31rslp2hmbp754ya9qfz-leaps-0.9.0-bin
```
