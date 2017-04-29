From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 13:41:36 +0000
Message-ID: <24733.c298169717@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#issuecomment-298169717
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed? IMHO those remarks are pretty remarkable, because they made me
look at what Firefox sends for "telemetry" with mitm-proxy and gasp a
little.

I'm 100% with you on this but source should be as impartial as possible.

Anyway, updates on this PR? It would really be a shame if this changes went lost. It's a lot better to be able to configure on compile time rather than relying on a ~200 lines userPrefs.js to disable all this nasty stuff.
