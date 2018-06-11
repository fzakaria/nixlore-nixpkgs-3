From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: add old version 1.10.8
Date: Mon, 11 Jun 2018 17:05:47 +0000
Message-ID: <41822.c396314815@nixpkgs.nixlore.dev>
In-Reply-To: <41822@nixpkgs.nixlore.dev>
References: <41822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41822#issuecomment-396314815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41822&attempt_id=38500b51-6dab-46e2-9e8a-ae3650d99ca4)

Attempted: asio_1_10, asio_1_12

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/asio-1.10.8'
make[1]: Leaving directory '/build/asio-1.10.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mrhnhrjhc9h9swxpm40gmb9pzz6ix7h0-asio-1.10.8
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mrhnhrjhc9h9swxpm40gmb9pzz6ix7h0-asio-1.10.8
checking for references to /build in /nix/store/mrhnhrjhc9h9swxpm40gmb9pzz6ix7h0-asio-1.10.8...
/nix/store/mrhnhrjhc9h9swxpm40gmb9pzz6ix7h0-asio-1.10.8
/nix/store/8qhkrv2cnxkc8ydjcbx5a402z3wsxb1f-asio-1.12.1
```
