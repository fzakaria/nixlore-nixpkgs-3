From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: disable tests
Date: Fri, 10 Aug 2018 10:21:58 +0000
Message-ID: <44864.c412042473@nixpkgs.nixlore.dev>
In-Reply-To: <44864@nixpkgs.nixlore.dev>
References: <44864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44864#issuecomment-412042473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44864&attempt_id=d4168452-405a-48d4-bca9-df16bc2be2ca)

Attempted: prometheus

Partial log (click to expand)
```
installing
post-installation fixup
Moving /nix/store/gqgpk60kpghxzndx9v87av5cqz3q5c59-prometheus-1.8.2-bin/share/doc to /nix/store/smnljgdp7lkjwyy8qkqicj73xwaj3pm3-prometheus-1.8.2/share/doc
Removing empty /nix/store/gqgpk60kpghxzndx9v87av5cqz3q5c59-prometheus-1.8.2-bin/share/ and (possibly) its parents
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqgpk60kpghxzndx9v87av5cqz3q5c59-prometheus-1.8.2-bin/bin
patching script interpreter paths in /nix/store/gqgpk60kpghxzndx9v87av5cqz3q5c59-prometheus-1.8.2-bin
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/smnljgdp7lkjwyy8qkqicj73xwaj3pm3-prometheus-1.8.2
/nix/store/gqgpk60kpghxzndx9v87av5cqz3q5c59-prometheus-1.8.2-bin
```
