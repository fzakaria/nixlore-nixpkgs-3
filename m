From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add a ghcDefault pkgset, pointing to current default
Date: Mon, 24 Apr 2017 14:03:13 +0000
Message-ID: <25070.c296678253@nixpkgs.nixlore.dev>
In-Reply-To: <25070@nixpkgs.nixlore.dev>
References: <25070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25070#issuecomment-296678253
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, people who inherit the ghc802 package set *should* probably inherit `haskellPackages`, really, unless they really want to hard-code a specific version.
