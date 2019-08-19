From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 08:24:48 +0000
Message-ID: <66762.c522466262@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522466262
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building with musl might be another way to shave off some bits, but it's not really used anywhere yet.

According to https://github.com/NixOS/rfcs/blob/0d1cc2015543039a6ffc73d821457dd9210f56d1/rfcs/0046-platform-support-tiers.md#tier-2-3, Musl-based package are on Tier 2 support, so they are infinitely-small close to be built by Hydra (Tier 2-ε is on Hydra).

cc @7c6f434c : can we suppose that Tier 2 support packages are allowed to be built by Hydra?
