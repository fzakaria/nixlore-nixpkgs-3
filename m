From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Tue, 31 Jul 2018 16:05:32 +0000
Message-ID: <44181.c409275937@nixpkgs.nixlore.dev>
In-Reply-To: <44181@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#issuecomment-409275937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44181&attempt_id=2cc7f26d-9dfe-43c1-90df-a4cc187e3926)

Attempted: bazel

Partial log (click to expand)
```
these paths will be fetched (98.80 MiB download, 101.39 MiB unpacked):
  /nix/store/gpirdnr7yl9wadd6hfc9my6yc4v93qry-bazel-0.15.2
  /nix/store/xkfg1m8q8zn0yc3fw8ds2d3sr6gcvfb5-bash
copying path '/nix/store/xkfg1m8q8zn0yc3fw8ds2d3sr6gcvfb5-bash' from 'https://cache.nixos.org'...
copying path '/nix/store/gpirdnr7yl9wadd6hfc9my6yc4v93qry-bazel-0.15.2' from 'https://cache.nixos.org'...
/nix/store/gpirdnr7yl9wadd6hfc9my6yc4v93qry-bazel-0.15.2
```
