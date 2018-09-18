From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 14:02:45 +0000
Message-ID: <46834.c422405537@nixpkgs.nixlore.dev>
In-Reply-To: <46834@nixpkgs.nixlore.dev>
References: <46834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46834#issuecomment-422405537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46834&attempt_id=099b41f8-54bc-487b-9539-a8b9ff657cc2)

Attempted: elf-header-real, stdenv

Partial log (click to expand)
```
these paths will be fetched (0.03 MiB download, 0.16 MiB unpacked):
  /nix/store/9wx3gfqmqcr2w5s9gnp79zfjbvca8zi1-elf-header
copying path '/nix/store/9wx3gfqmqcr2w5s9gnp79zfjbvca8zi1-elf-header' from 'https://cache.nixos.org'...
/nix/store/9wx3gfqmqcr2w5s9gnp79zfjbvca8zi1-elf-header
/nix/store/pjq5v1xgljr4ygb1h1xfybdjydczcqiw-stdenv-linux
```
