From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0 fails to build
Date: Sat, 02 Feb 2019 03:40:21 +0000
Message-ID: <54634.c459931787@nixpkgs.nixlore.dev>
In-Reply-To: <54634@nixpkgs.nixlore.dev>
References: <54634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54634#issuecomment-459931787
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce the original issue. I'm doing:
```bash
nix-build channel:nixos-18.09 -A julia_10
```
It downloads julia 1.0.3 from the binary cache just fine for me
