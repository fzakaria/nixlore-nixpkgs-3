From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: 0.7.6 -> 0.8
Date: Mon, 10 Feb 2020 16:08:31 +0000
Message-ID: <79714.r356062531@nixpkgs.nixlore.dev>
In-Reply-To: <79714@nixpkgs.nixlore.dev>
References: <79714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79714#pullrequestreview-356062531
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Tested compilation of all pkgs that depend on this change using `nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr 79714`
   - (unsurprisingly, it's only `lazydocker` itself)

Change looks good to me. Tested resulting executable on NixOS.

Reviewed-by: das-g <das-g@users.noreply.github.com>
