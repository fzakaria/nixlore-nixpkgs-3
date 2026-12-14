From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] miniupnpd: 2.3.10 -> 2.3.12
Date: Mon, 14 Dec 2026 20:47:20 +0000
Message-ID: <601946.c7713387101@nixpkgs.nixlore.dev>
In-Reply-To: <601946@nixpkgs.nixlore.dev>
References: <601946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601946#issuecomment-7713387101
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is reproducible but also already present before: https://hydra.nixos.org/build/356951359

I suspect that commits from #595907 might have fixed that for unstable but the PR doesn't look like it should be backported as a whole if we want to fix that.
