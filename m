From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-okta: init at 0.19.0
Date: Thu, 09 Aug 2018 14:49:19 +0000
Message-ID: <44819.c411784583@nixpkgs.nixlore.dev>
In-Reply-To: <44819@nixpkgs.nixlore.dev>
References: <44819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44819#issuecomment-411784583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44819&attempt_id=771af1ed-13eb-4a95-88cc-15f3f95eed0c)

Attempted: aws-okta

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/62nygfrxpvd99xxwsgpydr7g3x8jbq44-aws-okta-0.19.0-bin
shrinking /nix/store/62nygfrxpvd99xxwsgpydr7g3x8jbq44-aws-okta-0.19.0-bin/bin/aws-okta
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/62nygfrxpvd99xxwsgpydr7g3x8jbq44-aws-okta-0.19.0-bin/bin
patching script interpreter paths in /nix/store/62nygfrxpvd99xxwsgpydr7g3x8jbq44-aws-okta-0.19.0-bin
checking for references to /build in /nix/store/62nygfrxpvd99xxwsgpydr7g3x8jbq44-aws-okta-0.19.0-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/62nygfrxpvd99xxwsgpydr7g3x8jbq44-aws-okta-0.19.0-bin
```
