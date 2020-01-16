From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: from 2.24.1 -> to 2.25.0
Date: Thu, 16 Jan 2020 12:30:16 +0000
Message-ID: <77818.c575130590@nixpkgs.nixlore.dev>
In-Reply-To: <77818@nixpkgs.nixlore.dev>
References: <77818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77818#issuecomment-575130590
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has a hash mismatch for OfBorg as well as myself:

```
hash mismatch in fixed-output derivation '/nix/store/07a8jcsswk7f0p2lq3v5xsqqn7k4vaif-git-2.25.0.tar.xz':
  wanted: sha256:0r9j71y797nm5vm9n6d0irg6c7i8478cscs5zj8b8m5i5wbja278
  got:    sha256:1l58v42aazj0x9276gk8r9mwyl9pgp9w99aakz4xfhzv7wd2jq60
```
