From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Wed, 11 May 2022 01:41:16 +0000
Message-ID: <87909.c1123087701@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1123087701
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently running 
```
nix build -f . "nixosTests.installer" --keep-going 2>&1 | tee $(mktemp XXXXX)
```
on https://github.com/Artturin/nixpkgs/tree/always-cross-artturin
