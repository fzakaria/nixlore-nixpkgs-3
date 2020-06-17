From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Wed, 17 Jun 2020 18:30:32 +0000
Message-ID: <83874.c645546106@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-645546106
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, sorry for the delay. there are so many PRs and not enough people to review/merge everything.

while trying to build this I got this error though:
```
hash mismatch in fixed-output derivation '/nix/store/rjm7jr4lk3aq3daxvizhcglpc49mgnyw-SwiftShader-763957e':
  wanted: sha256:0mp77cp85mbs83wpwqhn3myzdfdid8jdq2mxf65cchb643amdsr3
  got:    sha256:0sdh48swx0qyq2nfkv1nggs14am0qc7z239qrxb69p2ddqm76g1s
cannot build derivation '/nix/store/jpw1yrmdwig3vg04vkin0lrb8c36yk5y-swiftshader-2020-06-17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fh8280hdfrcxxxpwxal3higzpbarvdar-env.drv': 1 dependencies couldn't be built
```

could you maybe squash the commits into one also?

cheers and thanks for contributing
