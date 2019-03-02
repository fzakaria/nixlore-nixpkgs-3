From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Sat, 02 Mar 2019 00:51:27 +0000
Message-ID: <56281.c468862303@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#issuecomment-468862303
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks really cool, it would help people (me) run nix on ARM with limited memory / disk space (by downloading a static nix and loading some external disk space and setting the nix store inside there).
Is this the right derivation to build?
```
nix build -f . pkgsStatic.pkgsCross.aarch64-multiplatform.nix
```
