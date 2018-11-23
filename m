From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imwheel: init at 1.0.0pre12
Date: Fri, 23 Nov 2018 23:20:20 +0000
Message-ID: <50868.c441328867@nixpkgs.nixlore.dev>
In-Reply-To: <50868@nixpkgs.nixlore.dev>
References: <50868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50868#issuecomment-441328867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50868&attempt_id=2e4d4346-088d-4008-9963-e9244b5a1950)

Attempted: imwheel

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12/man to /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12
shrinking /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12/bin/imwheel
gzipping man pages under /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12/bin
patching script interpreter paths in /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12
checking for references to /build in /nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12...
/nix/store/bdkqpcy260mn2mg1d3d4ad860jx1k8d7-imwheel-1.0.0pre12
```
