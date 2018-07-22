From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix on darwin
Date: Sun, 22 Jul 2018 23:43:45 +0000
Message-ID: <43988.c406906400@nixpkgs.nixlore.dev>
In-Reply-To: <43988@nixpkgs.nixlore.dev>
References: <43988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43988#issuecomment-406906400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43988&attempt_id=c74aa460-ea11-4912-bf32-aa4d8e91b290)

Attempted: mupdf

Partial log (click to expand)
```
these paths will be fetched (19.70 MiB download, 43.72 MiB unpacked):
  /nix/store/hldwrc59jndh2qypkgnwrwvf9fq93dbl-mupdf-1.13.0
  /nix/store/j8d0pf494z70qpcnk8xxp7cg0pnc8lrl-jbig2dec-0.14
  /nix/store/vkla3719qyi4lmbc2kkdv62wa1c2c9jb-mupdf-1.13.0-bin
copying path '/nix/store/j8d0pf494z70qpcnk8xxp7cg0pnc8lrl-jbig2dec-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/hldwrc59jndh2qypkgnwrwvf9fq93dbl-mupdf-1.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vkla3719qyi4lmbc2kkdv62wa1c2c9jb-mupdf-1.13.0-bin' from 'https://cache.nixos.org'...
/nix/store/vkla3719qyi4lmbc2kkdv62wa1c2c9jb-mupdf-1.13.0-bin
```
