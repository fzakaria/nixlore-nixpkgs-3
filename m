From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: fix auto update
Date: Fri, 25 Dec 2026 22:14:47 +0000
Message-ID: <607247.c8077694895@nixpkgs.nixlore.dev>
In-Reply-To: <607247@nixpkgs.nixlore.dev>
References: <607247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607247#issuecomment-8077694895
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now had the time to look at the update script. It's working just fine with `cargoHash` as-is, no need to migrate to `Cargo.lock`. Feel free to make an update PR with `cargoHash` instead of `cargoLock` once 3.8.2 is out, with the font bug fixed.
