From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-pbdZMQ: fix Darwin install
Date: Thu, 13 Jul 2017 23:28:30 +0000
Message-ID: <27358.c315229019@nixpkgs.nixlore.dev>
In-Reply-To: <27358@nixpkgs.nixlore.dev>
References: <27358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27358#issuecomment-315229019
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably get around the patch by just adding "which" as a native build input for it. Like in BiocCheck:

https://github.com/mnacamura/nixpkgs/blob/e9e09b1305de64b9c02a4719a2428f9c8ef5df45/pkgs/development/r-modules/default.nix#L239
