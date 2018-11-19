From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Mon, 19 Nov 2018 17:42:00 +0000
Message-ID: <50747.c439979852@nixpkgs.nixlore.dev>
In-Reply-To: <50747@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#issuecomment-439979852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50747&attempt_id=59c16d9d-4e34-44aa-b451-7ce2082918cf)

Attempted: traverso

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q9i3hcjpdfhjrb3byjpg39jywhivnmzw-traverso-0.49.5
shrinking /nix/store/q9i3hcjpdfhjrb3byjpg39jywhivnmzw-traverso-0.49.5/bin/traverso
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9i3hcjpdfhjrb3byjpg39jywhivnmzw-traverso-0.49.5/bin
patching script interpreter paths in /nix/store/q9i3hcjpdfhjrb3byjpg39jywhivnmzw-traverso-0.49.5
checking for references to /build in /nix/store/q9i3hcjpdfhjrb3byjpg39jywhivnmzw-traverso-0.49.5...
postPatchMkspecs
/nix/store/q9i3hcjpdfhjrb3byjpg39jywhivnmzw-traverso-0.49.5
```
