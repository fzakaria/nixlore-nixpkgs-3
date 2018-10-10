From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Wed, 10 Oct 2018 20:18:16 +0000
Message-ID: <48173.c428715910@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-428715910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=ca47ff5a-db34-4dc0-9bae-e9c0e514d76a)

Attempted: valgrind

Partial log (click to expand)
```
gzipping man pages under /nix/store/ia6g760pvm7gm969hm9ny8d67wghjqnh-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/ia6g760pvm7gm969hm9ny8d67wghjqnh-valgrind-3.14.0-man
checking for references to /build in /nix/store/ia6g760pvm7gm969hm9ny8d67wghjqnh-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7s6k8b2m9h135sbzrq4qd6yq2idm2j94-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/7s6k8b2m9h135sbzrq4qd6yq2idm2j94-valgrind-3.14.0-doc
checking for references to /build in /nix/store/7s6k8b2m9h135sbzrq4qd6yq2idm2j94-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/vdhldc50r7ma8a8vgmi8inrrjfrlngm7-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/vdhldc50r7ma8a8vgmi8inrrjfrlngm7-valgrind-3.14.0-debug
checking for references to /build in /nix/store/vdhldc50r7ma8a8vgmi8inrrjfrlngm7-valgrind-3.14.0-debug...
/nix/store/qwrffg73l0wyblhgxmg0hcrrdxaqblhz-valgrind-3.14.0
```
