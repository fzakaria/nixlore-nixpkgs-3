From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Treewide: use more HTTPS-enabled sources
Date: Sun, 25 Nov 2018 00:08:06 +0000
Message-ID: <51001.c441405174@nixpkgs.nixlore.dev>
In-Reply-To: <51001@nixpkgs.nixlore.dev>
References: <51001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51001#issuecomment-441405174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51001&attempt_id=facfa040-f583-43cf-b81f-a942b6ee54bb)

Attempted: libmatheval, super, tiptop

Partial log (click to expand)
```
these paths will be fetched (0.13 MiB download, 0.93 MiB unpacked):
  /nix/store/2rk45njmykpz8q663zl69ridwyjis6xd-super-3.30.0
  /nix/store/ng501mdmzpf798cm9ma6gzs6hncd96ij-tiptop-2.3.1
  /nix/store/qwmhfjzm7svj9nag7r0j8x33mqmgzsf8-libmatheval-1.1.11
copying path '/nix/store/qwmhfjzm7svj9nag7r0j8x33mqmgzsf8-libmatheval-1.1.11' from 'https://cache.nixos.org'...
copying path '/nix/store/2rk45njmykpz8q663zl69ridwyjis6xd-super-3.30.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ng501mdmzpf798cm9ma6gzs6hncd96ij-tiptop-2.3.1' from 'https://cache.nixos.org'...
/nix/store/qwmhfjzm7svj9nag7r0j8x33mqmgzsf8-libmatheval-1.1.11
/nix/store/2rk45njmykpz8q663zl69ridwyjis6xd-super-3.30.0
/nix/store/ng501mdmzpf798cm9ma6gzs6hncd96ij-tiptop-2.3.1
```
