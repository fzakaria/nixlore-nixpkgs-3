From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: use cmake as native build input
Date: Tue, 12 Jun 2018 20:15:38 +0000
Message-ID: <41900.c396718933@nixpkgs.nixlore.dev>
In-Reply-To: <41900@nixpkgs.nixlore.dev>
References: <41900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41900#issuecomment-396718933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41900&attempt_id=68730b44-a297-49a5-a7b6-219994d92091)

Attempted: llvm

Partial log (click to expand)
```
these paths will be fetched (34.41 MiB download, 219.39 MiB unpacked):
  /nix/store/xsc3rsqxrapyzicp3a19px1skwj3z4qk-llvm-5.0.2-lib
  /nix/store/zvv8vkmb0wp0499hk50n4nx6qb1gmwli-llvm-5.0.2
copying path '/nix/store/xsc3rsqxrapyzicp3a19px1skwj3z4qk-llvm-5.0.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/zvv8vkmb0wp0499hk50n4nx6qb1gmwli-llvm-5.0.2' from 'https://cache.nixos.org'...
/nix/store/zvv8vkmb0wp0499hk50n4nx6qb1gmwli-llvm-5.0.2
```
