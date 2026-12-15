From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] miniupnpd: 2.3.10 -> 2.3.12
Date: Tue, 15 Dec 2026 07:19:31 +0000
Message-ID: <601945.c7727019957@nixpkgs.nixlore.dev>
In-Reply-To: <601945@nixpkgs.nixlore.dev>
References: <601945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601945#issuecomment-7727019957
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't look at the log, but it's already failing on hydra as well: https://hydra.nixos.org/build/357610165

So probably same story as for 26.11: https://github.com/NixOS/nixpkgs/pull/601946#issuecomment-7713387101

(Probably fine to merge. But it would be kinda good to at least do something about the 26.11 test as to not have that failing for the next half a year (and completely wasting hydra CPU cycles).)
