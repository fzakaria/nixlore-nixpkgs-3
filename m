From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPackages: recurse in to package sets so Hydra builds clippy
Date: Wed, 08 Jan 2020 13:58:35 +0000
Message-ID: <77320.r339879675@nixpkgs.nixlore.dev>
In-Reply-To: <77320@nixpkgs.nixlore.dev>
References: <77320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77320#pullrequestreview-339879675
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This isn't a full package set but just a couple of namespaced tools so recursing (including nix-env -q) should be fine.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
