From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add various lua modules
Date: Mon, 30 Jul 2018 17:18:20 +0000
Message-ID: <44235.c408941629@nixpkgs.nixlore.dev>
In-Reply-To: <44235@nixpkgs.nixlore.dev>
References: <44235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44235#issuecomment-408941629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44235&attempt_id=1dff4041-a0d2-4199-80c0-4a012c9a4f0f)

Attempted: knot-resolver

Partial log (click to expand)
```
these paths will be fetched (0.93 MiB download, 4.22 MiB unpacked):
  /nix/store/6c2nqnfz3i9s2kwbia5haq85abnprbz2-luajit-2.1.0-beta3
  /nix/store/ddpj1ca7mxjy57b0a8fma1kcgdni0zln-knot-resolver-2.4.0
  /nix/store/v8b3y4icqbcvyvckm9lxlpil7ignm4bf-knot-dns-2.6.8
  /nix/store/vxv3iv2qav71q7c1gkd7jdjzdqwy4i1m-lmdb-0.9.22
copying path '/nix/store/vxv3iv2qav71q7c1gkd7jdjzdqwy4i1m-lmdb-0.9.22' from 'https://cache.nixos.org'...
copying path '/nix/store/6c2nqnfz3i9s2kwbia5haq85abnprbz2-luajit-2.1.0-beta3' from 'https://cache.nixos.org'...
copying path '/nix/store/v8b3y4icqbcvyvckm9lxlpil7ignm4bf-knot-dns-2.6.8' from 'https://cache.nixos.org'...
copying path '/nix/store/ddpj1ca7mxjy57b0a8fma1kcgdni0zln-knot-resolver-2.4.0' from 'https://cache.nixos.org'...
/nix/store/ddpj1ca7mxjy57b0a8fma1kcgdni0zln-knot-resolver-2.4.0
```
