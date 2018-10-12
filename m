From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allegro: fix v4.4.2 src URL
Date: Fri, 12 Oct 2018 20:30:42 +0000
Message-ID: <48287.c429453477@nixpkgs.nixlore.dev>
In-Reply-To: <48287@nixpkgs.nixlore.dev>
References: <48287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48287#issuecomment-429453477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48287&attempt_id=e880a6e6-91d8-4850-895e-23a6faa58a9b)

Attempted: allegro

Partial log (click to expand)
```
these paths will be fetched (1.02 MiB download, 5.58 MiB unpacked):
  /nix/store/4vh03p1n1lgnqyyhx65965wps0z445yl-allegro-4.4.2
  /nix/store/j9yhsijmzw0g1pr8rz1bw1d6lgjj2zkz-xf86dgaproto-2.1
  /nix/store/qm207zxb1shypis7chlfyqdhd2vr5gl0-libXxf86dga-1.1.4
copying path '/nix/store/j9yhsijmzw0g1pr8rz1bw1d6lgjj2zkz-xf86dgaproto-2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qm207zxb1shypis7chlfyqdhd2vr5gl0-libXxf86dga-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/4vh03p1n1lgnqyyhx65965wps0z445yl-allegro-4.4.2' from 'https://cache.nixos.org'...
/nix/store/4vh03p1n1lgnqyyhx65965wps0z445yl-allegro-4.4.2
```
