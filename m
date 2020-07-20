From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g933-utils: init at unstable-2019-08-04
Date: Mon, 20 Jul 2020 06:09:55 +0000
Message-ID: <85398.c660824401@nixpkgs.nixlore.dev>
In-Reply-To: <85398@nixpkgs.nixlore.dev>
References: <85398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85398#issuecomment-660824401
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, sadly I got this during reviewing:
```
hash mismatch in fixed-output derivation '/nix/store/d1fppqafi2c19jgib2ijn61dmp189hgp-g933-utils-unstable-2019-08-04-vendor.tar.gz':
  wanted: sha256:00ccvv5zv6y017f6ckg1ayc2spqxcp5ygkldz65g2ihbxcnn633v
  got:    sha256:16xgk4rc36d6lylh2dzv63ryq9s7fli3h2qva1m1p6f0gpasnk7w
cannot build derivation '/nix/store/jmksn7absc9030w8r41zl7fxiwigzlms-g933-utils-unstable-2019-08-04.drv': 1 dependencies couldn't be built
```
