From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Tue, 03 Jul 2018 21:23:29 +0000
Message-ID: <42940.c402296040@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-402296040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=b8dfc361-d370-49aa-9b42-d90ca5263ec6)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y5b6jjbckd9qyl5nhnnhxd6y93c25p7q-xapian-1.4.6-man
gzipping man pages under /nix/store/y5b6jjbckd9qyl5nhnnhxd6y93c25p7q-xapian-1.4.6-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y5b6jjbckd9qyl5nhnnhxd6y93c25p7q-xapian-1.4.6-man
checking for references to /build in /nix/store/y5b6jjbckd9qyl5nhnnhxd6y93c25p7q-xapian-1.4.6-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/akgkmd1f0barmhzqgwyr1ki82hxvp52i-xapian-1.4.6-doc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/akgkmd1f0barmhzqgwyr1ki82hxvp52i-xapian-1.4.6-doc
checking for references to /build in /nix/store/akgkmd1f0barmhzqgwyr1ki82hxvp52i-xapian-1.4.6-doc...
/nix/store/2b90xiak6b86i97lis8iv8lj18kidqfb-xapian-1.4.6
```
