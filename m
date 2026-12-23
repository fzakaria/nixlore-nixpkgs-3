From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: TLS recommendations updates
Date: Wed, 23 Dec 2026 16:57:59 +0000
Message-ID: <598618.c8001195342@nixpkgs.nixlore.dev>
In-Reply-To: <598618@nixpkgs.nixlore.dev>
References: <598618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598618#issuecomment-8001195342
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --no-out-link -A nixosTests.h2o
/nix/store/n3pl9nmw3bp5zhvh4xbn2gg7qpznkm8h-vm-test-run-h2o-basic
/nix/store/lj2fm7j6arna5dmp86812hc9055vbsmi-vm-test-run-h2o-mruby
/nix/store/z4jj7n3crrb0y7i4663yxcyx7zxxl4z0-vm-test-run-h2o-tls-recommendations
```
