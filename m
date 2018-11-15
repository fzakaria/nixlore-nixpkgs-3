From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.1.0 -> 3.2.0
Date: Thu, 15 Nov 2018 21:59:58 +0000
Message-ID: <50406.c439205734@nixpkgs.nixlore.dev>
In-Reply-To: <50406@nixpkgs.nixlore.dev>
References: <50406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50406#issuecomment-439205734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50406&attempt_id=4d50176a-2ab5-4b64-a6f0-62ed6e721c9f)

Attempted: sops

Partial log (click to expand)
```
go.mozilla.org/sops/cmd/sops
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ih689fwascghp3symrpkxvf3rypsznr-sops-3.2.0-bin
shrinking /nix/store/0ih689fwascghp3symrpkxvf3rypsznr-sops-3.2.0-bin/bin/sops
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ih689fwascghp3symrpkxvf3rypsznr-sops-3.2.0-bin/bin
patching script interpreter paths in /nix/store/0ih689fwascghp3symrpkxvf3rypsznr-sops-3.2.0-bin
checking for references to /build in /nix/store/0ih689fwascghp3symrpkxvf3rypsznr-sops-3.2.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
