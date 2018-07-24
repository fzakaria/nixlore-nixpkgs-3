From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove some more crossAttrs
Date: Tue, 24 Jul 2018 22:58:41 +0000
Message-ID: <44066.c407578627@nixpkgs.nixlore.dev>
In-Reply-To: <44066@nixpkgs.nixlore.dev>
References: <44066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44066#issuecomment-407578627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44066&attempt_id=28ced1cc-2956-4023-b563-c2700eccaaf2)

Attempted: curl, kmod, libxml2, newt, sharutils

Partial log (click to expand)
```
these paths will be fetched (0.22 MiB download, 1.34 MiB unpacked):
  /nix/store/3nmy2gjj1pjd3nqvzkr28k18jl3l60a7-sharutils-4.15.2
copying path '/nix/store/3nmy2gjj1pjd3nqvzkr28k18jl3l60a7-sharutils-4.15.2' from 'https://cache.nixos.org'...
/nix/store/228s4k6k1dyhfanlmz7r9k585kaybv13-curl-7.61.0-bin
/nix/store/6009qbgng3rvqrgrssgfvsyz4zz2h9av-kmod-25
/nix/store/v6zql9axnwh0dz9qjjj57mkfr3v8dxzx-libxml2-2.9.8-bin
/nix/store/1cnglihsh1qyw34rz3864v1nxmws5lms-newt-0.52.20
/nix/store/3nmy2gjj1pjd3nqvzkr28k18jl3l60a7-sharutils-4.15.2
```
