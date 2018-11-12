From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 3.1 -> 3.2
Date: Mon, 12 Nov 2018 09:45:36 +0000
Message-ID: <50261.c437817592@nixpkgs.nixlore.dev>
In-Reply-To: <50261@nixpkgs.nixlore.dev>
References: <50261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50261#issuecomment-437817592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50261&attempt_id=17cbae5c-e5dd-4b33-8278-8a28a7f495ec)

Attempted: nano

Partial log (click to expand)
```
gzipping man pages under /nix/store/h08f44nkwjkrywz99g5yajzg0f90x8r9-nano-3.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h08f44nkwjkrywz99g5yajzg0f90x8r9-nano-3.2/bin
patching script interpreter paths in /nix/store/h08f44nkwjkrywz99g5yajzg0f90x8r9-nano-3.2
checking for references to /build in /nix/store/h08f44nkwjkrywz99g5yajzg0f90x8r9-nano-3.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/400ky8rin636p1v467aw7jwr7w7l4bhn-nano-3.2-info
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/400ky8rin636p1v467aw7jwr7w7l4bhn-nano-3.2-info
checking for references to /build in /nix/store/400ky8rin636p1v467aw7jwr7w7l4bhn-nano-3.2-info...
/nix/store/h08f44nkwjkrywz99g5yajzg0f90x8r9-nano-3.2
```
