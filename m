From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Sun, 07 Feb 2021 15:25:16 +0000
Message-ID: <81459.r585025553@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#pullrequestreview-585025553
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `nix-build -A hello && result/bin/hello`; works fine.

Will need to be rebased and have some minor conflicts fixed.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
