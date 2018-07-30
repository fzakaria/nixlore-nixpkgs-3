From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add various lua modules
Date: Mon, 30 Jul 2018 17:18:40 +0000
Message-ID: <44235.c408941762@nixpkgs.nixlore.dev>
In-Reply-To: <44235@nixpkgs.nixlore.dev>
References: <44235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44235#issuecomment-408941762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44235&attempt_id=9166d424-d94e-4e70-805e-0644c7756c42)

Attempted: knot-resolver

Partial log (click to expand)
```
these paths will be fetched (0.99 MiB download, 4.17 MiB unpacked):
  /nix/store/03gk72hk8wp1xjnyzi79jc4xxshg8fqf-luajit-2.1.0-beta3
  /nix/store/ab1rwcqirffp350ddd1jn9rwrj7a2zfa-knot-dns-2.6.8
  /nix/store/aqbf5knvvb4d40bz01q2qvarf9zcv19s-knot-resolver-2.4.0
  /nix/store/xfznf07wj4bgrajyd6d1hhbpxjfskn5b-lmdb-0.9.22
copying path '/nix/store/xfznf07wj4bgrajyd6d1hhbpxjfskn5b-lmdb-0.9.22' from 'https://cache.nixos.org'...
copying path '/nix/store/03gk72hk8wp1xjnyzi79jc4xxshg8fqf-luajit-2.1.0-beta3' from 'https://cache.nixos.org'...
copying path '/nix/store/ab1rwcqirffp350ddd1jn9rwrj7a2zfa-knot-dns-2.6.8' from 'https://cache.nixos.org'...
copying path '/nix/store/aqbf5knvvb4d40bz01q2qvarf9zcv19s-knot-resolver-2.4.0' from 'https://cache.nixos.org'...
/nix/store/aqbf5knvvb4d40bz01q2qvarf9zcv19s-knot-resolver-2.4.0
```
