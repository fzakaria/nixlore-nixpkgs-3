From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psstop: init at 1.3
Date: Mon, 30 Apr 2018 18:30:36 +0000
Message-ID: <39737.c385487582@nixpkgs.nixlore.dev>
In-Reply-To: <39737@nixpkgs.nixlore.dev>
References: <39737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39737#issuecomment-385487582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39737&attempt_id=d7f4bbb9-5291-4679-b2dd-e2924908cffc)

Attempted: psstop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dcyscc53jcc06wz2r7bw8sdk9xyi4c8m-psstop-1.3
shrinking /nix/store/dcyscc53jcc06wz2r7bw8sdk9xyi4c8m-psstop-1.3/bin/psstop
gzipping man pages under /nix/store/dcyscc53jcc06wz2r7bw8sdk9xyi4c8m-psstop-1.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dcyscc53jcc06wz2r7bw8sdk9xyi4c8m-psstop-1.3/bin
patching script interpreter paths in /nix/store/dcyscc53jcc06wz2r7bw8sdk9xyi4c8m-psstop-1.3
checking for references to /build in /nix/store/dcyscc53jcc06wz2r7bw8sdk9xyi4c8m-psstop-1.3...
/nix/store/dcyscc53jcc06wz2r7bw8sdk9xyi4c8m-psstop-1.3
```
