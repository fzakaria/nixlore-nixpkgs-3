From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchCargoTarball: backport to 20.03
Date: Fri, 14 Feb 2020 22:02:30 +0000
Message-ID: <79981.r359245165@nixpkgs.nixlore.dev>
In-Reply-To: <79981@nixpkgs.nixlore.dev>
References: <79981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79981#pullrequestreview-359245165
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before we backport this to a release branch, can you please check out if/why this patch breaks custom build commands for crates in the `buildPhase`? (Example: https://hydra.nixos.org/build/112753750, already fixed in ce84052ef78c2e6b94f76e974d294109bab78948 by using the new fetcher).
