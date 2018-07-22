From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix on darwin
Date: Sun, 22 Jul 2018 23:43:20 +0000
Message-ID: <43988.c406906369@nixpkgs.nixlore.dev>
In-Reply-To: <43988@nixpkgs.nixlore.dev>
References: <43988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43988#issuecomment-406906369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43988&attempt_id=944350c0-edd9-447a-88f0-058759ca2485)

Attempted: mupdf

Partial log (click to expand)
```
these paths will be fetched (19.89 MiB download, 44.15 MiB unpacked):
  /nix/store/4bb1zfnjfbz0xw9bnbaszdy7hgj2wycs-jbig2dec-0.14
  /nix/store/z1n0nwrrnf75k87gjczc8qxagd7k3ry9-mupdf-1.13.0
  /nix/store/zq1kc8h9y8qzvpyr722wlxym3m1fmdn1-mupdf-1.13.0-bin
copying path '/nix/store/4bb1zfnjfbz0xw9bnbaszdy7hgj2wycs-jbig2dec-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/z1n0nwrrnf75k87gjczc8qxagd7k3ry9-mupdf-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zq1kc8h9y8qzvpyr722wlxym3m1fmdn1-mupdf-1.13.0-bin' from 'https://cache.nixos.org'...
/nix/store/zq1kc8h9y8qzvpyr722wlxym3m1fmdn1-mupdf-1.13.0-bin
```
