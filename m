From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: 0.16.0 -> 0.18.0
Date: Thu, 22 Nov 2018 20:52:37 +0000
Message-ID: <50922.c441118470@nixpkgs.nixlore.dev>
In-Reply-To: <50922@nixpkgs.nixlore.dev>
References: <50922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50922#issuecomment-441118470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50922&attempt_id=1857cff1-f1e1-4f94-bfd8-4b508c5938cd)

Attempted: skaffold

Partial log (click to expand)
```
github.com/GoogleContainerTools/skaffold/cmd/skaffold
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2b7fa7ainkl35sp8n8gwhcv6x657rf9i-skaffold-0.18.0-bin
shrinking /nix/store/2b7fa7ainkl35sp8n8gwhcv6x657rf9i-skaffold-0.18.0-bin/bin/skaffold
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2b7fa7ainkl35sp8n8gwhcv6x657rf9i-skaffold-0.18.0-bin/bin
patching script interpreter paths in /nix/store/2b7fa7ainkl35sp8n8gwhcv6x657rf9i-skaffold-0.18.0-bin
checking for references to /build in /nix/store/2b7fa7ainkl35sp8n8gwhcv6x657rf9i-skaffold-0.18.0-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
```
