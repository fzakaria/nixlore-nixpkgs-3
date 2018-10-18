From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Thu, 18 Oct 2018 11:21:09 +0000
Message-ID: <46844.c430971463@nixpkgs.nixlore.dev>
In-Reply-To: <46844@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#issuecomment-430971463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46844&attempt_id=ed1299dd-ca02-4c51-837b-f23c8499bf19)

Attempted: gImageReader

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/4gx7cv8dyqdvzqx58gjsr1r02ckd9aix-gImageReader-3.2.99/bin/gimagereader-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/4gx7cv8dyqdvzqx58gjsr1r02ckd9aix-gImageReader-3.2.99
shrinking /nix/store/4gx7cv8dyqdvzqx58gjsr1r02ckd9aix-gImageReader-3.2.99/bin/.gimagereader-gtk-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4gx7cv8dyqdvzqx58gjsr1r02ckd9aix-gImageReader-3.2.99/bin
patching script interpreter paths in /nix/store/4gx7cv8dyqdvzqx58gjsr1r02ckd9aix-gImageReader-3.2.99
checking for references to /build in /nix/store/4gx7cv8dyqdvzqx58gjsr1r02ckd9aix-gImageReader-3.2.99...
/nix/store/4gx7cv8dyqdvzqx58gjsr1r02ckd9aix-gImageReader-3.2.99
```
