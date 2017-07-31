From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb service is not processing /nix/store
Date: Mon, 31 Jul 2017 05:07:37 +0000
Message-ID: <24249.c318968975@nixpkgs.nixlore.dev>
In-Reply-To: <24249@nixpkgs.nixlore.dev>
References: <24249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24249#issuecomment-318968975
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a sidenote, the option services.locate.includeStore was renamed to services.locate.prunePaths.
