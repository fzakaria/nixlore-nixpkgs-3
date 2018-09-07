From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] japa: 0.8.4 -> 0.9.2
Date: Fri, 07 Sep 2018 03:02:54 +0000
Message-ID: <46266.c419306990@nixpkgs.nixlore.dev>
In-Reply-To: <46266@nixpkgs.nixlore.dev>
References: <46266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46266#issuecomment-419306990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46266&attempt_id=d2c706ab-5d58-4a95-9c2a-6805a2cf9e17)

Attempted: japa

Partial log (click to expand)
```
install -d /nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2/bin
install -m 755 japa /nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2
shrinking /nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2/bin/japa
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2/bin
patching script interpreter paths in /nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2
checking for references to /build in /nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2...
/nix/store/chr2gn17mmqr03y8yjngap9i1hl1zib8-japa-0.9.2
```
