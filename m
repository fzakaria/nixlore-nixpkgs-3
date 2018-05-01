From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Refactor libprefixed packages to multioutput
Date: Tue, 01 May 2018 19:13:48 +0000
Message-ID: <38494.c385761496@nixpkgs.nixlore.dev>
In-Reply-To: <38494@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494#issuecomment-385761496
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me note here (too) that I think that some parts of `libOnly` are useful https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385682730 and that the problem, as I see it, is not only that `libOnly` can be implemented with multiple outputs, but that it also is not a use-flag, i.e. derivations that use it are not monoidal https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385690025 and monoidal derivations are FTW.
