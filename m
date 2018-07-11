From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Wed, 11 Jul 2018 13:35:42 +0000
Message-ID: <43352.c404171536@nixpkgs.nixlore.dev>
In-Reply-To: <43352@nixpkgs.nixlore.dev>
References: <43352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43352#issuecomment-404171536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43352&attempt_id=1c16eb1e-ea26-4913-9663-50aeccc562fd)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4ymvy0g40qkvrkbj3zx9djyydpwzjwbx-e2fsprogs-1.44.3-man
gzipping man pages under /nix/store/4ymvy0g40qkvrkbj3zx9djyydpwzjwbx-e2fsprogs-1.44.3-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4ymvy0g40qkvrkbj3zx9djyydpwzjwbx-e2fsprogs-1.44.3-man
checking for references to /build in /nix/store/4ymvy0g40qkvrkbj3zx9djyydpwzjwbx-e2fsprogs-1.44.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/85d7185dnav4816sp47195mv3krb7yr5-e2fsprogs-1.44.3-info
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/85d7185dnav4816sp47195mv3krb7yr5-e2fsprogs-1.44.3-info
checking for references to /build in /nix/store/85d7185dnav4816sp47195mv3krb7yr5-e2fsprogs-1.44.3-info...
/nix/store/ij5vpw785n6wsghr9yvapacl6anaamg7-e2fsprogs-1.44.3-bin
```
