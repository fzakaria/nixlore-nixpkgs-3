From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Mon, 09 Jul 2018 17:34:36 +0000
Message-ID: <42885.c403558868@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-403558868
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably why the build is failing on `nixos`:

```
/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash: /build/gildas-src-jul18a/integ/x86_64-linux-gfortran-openmp/bin/gag-makedepend.pl: /usr/bin/perl: bad interpreter: No such file or directory
Updated dependencies in built/x86_64-linux-gfortran-openmp/Makefile.deps
```
