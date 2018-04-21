From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm-tools: init at github master
Date: Sat, 21 Apr 2018 20:53:57 +0000
Message-ID: <25768.c383329177@nixpkgs.nixlore.dev>
In-Reply-To: <25768@nixpkgs.nixlore.dev>
References: <25768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25768#issuecomment-383329177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25768&attempt_id=80ef2f3c-3eb8-401e-91f6-aa05a18610a3)

Attempted: ecm-tools

Partial log (click to expand)
```
install -m 755 bin2ecm /nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools/bin/
ln -s bin2ecm /nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools/bin/ecm2bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools
shrinking /nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools/bin/bin2ecm
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools/bin
patching script interpreter paths in /nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools
checking for references to /build in /nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools...
/nix/store/abm2yz42ls8vlhgpvp52iqayg5nmbvq2-ecm-tools
```
