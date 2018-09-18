From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 16:50:38 +0000
Message-ID: <46838.c422467517@nixpkgs.nixlore.dev>
In-Reply-To: <46838@nixpkgs.nixlore.dev>
References: <46838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46838#issuecomment-422467517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46838&attempt_id=6721cba0-1b62-414d-911a-70438b596bbf)

Attempted: elf-header-real, stdenv

Partial log (click to expand)
```
these paths will be fetched (0.04 MiB download, 0.20 MiB unpacked):
  /nix/store/d90nn8g9711j6xfb89a7wl0yc66l7gzj-elf-header
  /nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux
copying path '/nix/store/d90nn8g9711j6xfb89a7wl0yc66l7gzj-elf-header' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/d90nn8g9711j6xfb89a7wl0yc66l7gzj-elf-header
/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux
```
