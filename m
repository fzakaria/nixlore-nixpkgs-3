From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Fri, 20 Oct 2023 07:16:18 +0000
Message-ID: <18995.c1772209375@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1772209375
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vars for only nixpkgs packages (no nix-shell) can be set at `genericBuild`
Currently, it's done for no gzip timestamps 
https://github.com/NixOS/nixpkgs/blob/680602e764930d0a0000f0959db395903c38214b/pkgs/stdenv/generic/setup.sh#L1543-L1545
