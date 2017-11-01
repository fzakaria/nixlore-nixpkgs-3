From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Wed, 01 Nov 2017 16:55:13 +0000
Message-ID: <31094.c341167679@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-341167679
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh... I should start testing packages via `nix-build -I nixpkgs=... '<nixpkgs>' -A ibus` instead of `nix-build -E "with import <nixpkgs> {}; callPackage ./. { ... }"`. I'll fix the top-level definition and be right back.
