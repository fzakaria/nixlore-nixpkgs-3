From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pruneLibtoolFiles: init setup hook
Date: Mon, 11 Jun 2018 02:23:42 +0000
Message-ID: <41819.c396105378@nixpkgs.nixlore.dev>
In-Reply-To: <41819@nixpkgs.nixlore.dev>
References: <41819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41819#issuecomment-396105378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41819&attempt_id=d31c4ccb-30e7-4cb7-b1de-27bc34a6c3be)

Attempted: pruneLibtoolFiles

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/xiklfkggbx11ajjj614kcxg33jz6g2vj-prune-libtool-files.drv
these paths will be fetched (0.11 MiB download, 0.26 MiB unpacked):
  /nix/store/r4796h6pmcfds0m8ln9dcvkx5n2a23z4-stdenv-darwin
  /nix/store/wwpsf6lp73i2fpzv6cdics69zas7rx05-patch-2.7.6
copying path '/nix/store/wwpsf6lp73i2fpzv6cdics69zas7rx05-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/r4796h6pmcfds0m8ln9dcvkx5n2a23z4-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/xiklfkggbx11ajjj614kcxg33jz6g2vj-prune-libtool-files.drv'...
/nix/store/03hzid4gczvi3drjq06h2b5i2r41hlgz-prune-libtool-files
```
