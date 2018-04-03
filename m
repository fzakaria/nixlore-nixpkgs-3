From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 17.3.6 -> 17.3.7, use llvm6
Date: Tue, 03 Apr 2018 13:07:45 +0000
Message-ID: <38385.c378243412@nixpkgs.nixlore.dev>
In-Reply-To: <38385@nixpkgs.nixlore.dev>
References: <38385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38385#issuecomment-378243412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38385&attempt_id=a0ceec6b-c357-42e7-867f-df979e1535ea)

Attempted: libGL

Partial log (click to expand)
```
  /nix/store/fp9dd5gjy3gcnnw5hppxmvhi0sg78mz9-mesa-8.0.5
  /nix/store/lbmgbcj8v3d6fgskqin9j217lfskgvwn-libXext-1.3.3
  /nix/store/m432ap9zadn52aifzh8j0ba0az4v5blv-libxcb-1.12
  /nix/store/ymjyc7zrhnkn7s8lh63mwk0yrwn4r6m3-apple-framework-OpenGL
copying path '/nix/store/ymjyc7zrhnkn7s8lh63mwk0yrwn4r6m3-apple-framework-OpenGL' from 'https://cache.nixos.org'...
copying path '/nix/store/m432ap9zadn52aifzh8j0ba0az4v5blv-libxcb-1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/1906sb2f0ndip2j9yr3av5lzq3plilk8-libX11-1.6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/lbmgbcj8v3d6fgskqin9j217lfskgvwn-libXext-1.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fp9dd5gjy3gcnnw5hppxmvhi0sg78mz9-mesa-8.0.5' from 'https://cache.nixos.org'...
/nix/store/fp9dd5gjy3gcnnw5hppxmvhi0sg78mz9-mesa-8.0.5
```
