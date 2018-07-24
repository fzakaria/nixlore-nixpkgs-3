From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: use tested version when `doCheckByDefault` is set
Date: Tue, 24 Jul 2018 11:16:40 +0000
Message-ID: <43702.c407370225@nixpkgs.nixlore.dev>
In-Reply-To: <43702@nixpkgs.nixlore.dev>
References: <43702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43702#issuecomment-407370225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43702&attempt_id=8a8fba79-d0ef-4c4d-b929-7d683cfba96c)

Attempted: glib

Partial log (click to expand)
```
  /nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27
  /nix/store/vm7czzwvpwlsd9hkva2y3pr343vbc4zr-zlib-1.2.11
  /nix/store/w7filpq81117s6lz6hnjcjr867zhr9z5-util-linux-2.32.1
copying path '/nix/store/v7hg431d55q30gy7hqlpiji3jnvi8gs3-glibc-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/rlg88dc96j16bycaislwxnki4cyknax9-libffi-3.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ai2z7yrsy9h13ns3nhqzcx0010kvvvdg-pcre-8.42' from 'https://cache.nixos.org'...
copying path '/nix/store/w7filpq81117s6lz6hnjcjr867zhr9z5-util-linux-2.32.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vm7czzwvpwlsd9hkva2y3pr343vbc4zr-zlib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/j2gd7m9sxwz3j55m9nmginqpfwy6a9zc-glib-2.56.0' from 'https://cache.nixos.org'...
/nix/store/j2gd7m9sxwz3j55m9nmginqpfwy6a9zc-glib-2.56.0
```
