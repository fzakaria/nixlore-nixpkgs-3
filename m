From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Thu, 22 Nov 2018 00:33:49 +0000
Message-ID: <50747.c440865155@nixpkgs.nixlore.dev>
In-Reply-To: <50747@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#issuecomment-440865155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50747&attempt_id=b96b2794-eb66-4695-bae2-db6cb00687de)

Attempted: traverso

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hixji58mabx0mhmscxyd9wrvkw2qmchq-traverso-0.49.5
shrinking /nix/store/hixji58mabx0mhmscxyd9wrvkw2qmchq-traverso-0.49.5/bin/traverso
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hixji58mabx0mhmscxyd9wrvkw2qmchq-traverso-0.49.5/bin
patching script interpreter paths in /nix/store/hixji58mabx0mhmscxyd9wrvkw2qmchq-traverso-0.49.5
checking for references to /build in /nix/store/hixji58mabx0mhmscxyd9wrvkw2qmchq-traverso-0.49.5...
postPatchMkspecs
/nix/store/hixji58mabx0mhmscxyd9wrvkw2qmchq-traverso-0.49.5
```
