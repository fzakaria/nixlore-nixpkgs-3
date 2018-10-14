From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Sun, 14 Oct 2018 01:07:33 +0000
Message-ID: <48354.c429587917@nixpkgs.nixlore.dev>
In-Reply-To: <48354@nixpkgs.nixlore.dev>
References: <48354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48354#issuecomment-429587917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48354&attempt_id=1da5d0db-64aa-4b7b-a320-80a9560935e1)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kyif636cmkr6drhz632bqm47hcg8zj8d-valgrind-3.14.0-man
gzipping man pages under /nix/store/kyif636cmkr6drhz632bqm47hcg8zj8d-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/kyif636cmkr6drhz632bqm47hcg8zj8d-valgrind-3.14.0-man
checking for references to /build in /nix/store/kyif636cmkr6drhz632bqm47hcg8zj8d-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/f0sd2ymdpcsbqhwgpj07h322mbcb5y4i-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/f0sd2ymdpcsbqhwgpj07h322mbcb5y4i-valgrind-3.14.0-doc
checking for references to /build in /nix/store/f0sd2ymdpcsbqhwgpj07h322mbcb5y4i-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/p8mrlplq2di41g16pj7pa33dp5ynav9c-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/p8mrlplq2di41g16pj7pa33dp5ynav9c-valgrind-3.14.0-debug
checking for references to /build in /nix/store/p8mrlplq2di41g16pj7pa33dp5ynav9c-valgrind-3.14.0-debug...
```
