From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptfdisk: 1.0.3 -> 1.0.4
Date: Sun, 22 Jul 2018 07:50:23 +0000
Message-ID: <43960.c406848002@nixpkgs.nixlore.dev>
In-Reply-To: <43960@nixpkgs.nixlore.dev>
References: <43960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43960#issuecomment-406848002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43960&attempt_id=e6dbdb92-d179-497d-b10b-5855362dc79d)

Attempted: gptfdisk

Partial log (click to expand)
```
shrinking /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4/sbin/fixparts
shrinking /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4/sbin/sgdisk
shrinking /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4/sbin/gdisk
gzipping man pages under /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4/sbin
patching script interpreter paths in /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4
checking for references to /build in /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4...
moving /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4/sbin/* to /nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4/bin
/nix/store/c2za31giqv91i4qm2n9hzvfbwczwxkka-gptfdisk-1.0.4
```
