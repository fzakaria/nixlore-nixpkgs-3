From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: write cargo config to temporary file instead of source dir
Date: Mon, 26 Nov 2018 14:54:58 +0000
Message-ID: <51028.c441666692@nixpkgs.nixlore.dev>
In-Reply-To: <51028@nixpkgs.nixlore.dev>
References: <51028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51028#issuecomment-441666692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51028&attempt_id=a1a78b81-62df-48e4-a749-4b5ae814d423)

Attempted: fd

Partial log (click to expand)
```
these paths will be fetched (0.77 MiB download, 2.62 MiB unpacked):
  /nix/store/z62n4sd4bfx3a6vjg3af5bgv8s5v9hvn-fd-7.2.0
copying path '/nix/store/z62n4sd4bfx3a6vjg3af5bgv8s5v9hvn-fd-7.2.0' from 'https://cache.nixos.org'...
/nix/store/z62n4sd4bfx3a6vjg3af5bgv8s5v9hvn-fd-7.2.0
```
