From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Separate fix-point from config importing hacks and other impurities
Date: Mon, 11 Jul 2016 14:23:52 +0000
Message-ID: <16826.c231749583@nixpkgs.nixlore.dev>
In-Reply-To: <16826@nixpkgs.nixlore.dev>
References: <16826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16826#issuecomment-231749583
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to fetch the impure bits in one hand, the pkgs/top-level in the other hand and assemble them in pkgs/default.nix maybe? That would avoid the forced dependency between impure -> top-level.
