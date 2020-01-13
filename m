From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix cross compilation build failure (again)
Date: Mon, 13 Jan 2020 03:01:23 +0000
Message-ID: <77525.r341625305@nixpkgs.nixlore.dev>
In-Reply-To: <77525@nixpkgs.nixlore.dev>
References: <77525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77525#pullrequestreview-341625305
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Applied on top of 2d4f45188d0342c8c992084301e131aa60ed9979 and it unclogged things.

```
nix-build -A pkgsCross.aarch64-multiplatform.hello
```

That's as far as my current testing goes, Mobile NixOS stage-1 is currently building.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
