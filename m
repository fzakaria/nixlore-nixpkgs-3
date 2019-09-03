From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump patchelf and patchelfUnstable to 0.10
Date: Tue, 03 Sep 2019 20:26:32 +0000
Message-ID: <58715.c527625464@nixpkgs.nixlore.dev>
In-Reply-To: <58715@nixpkgs.nixlore.dev>
References: <58715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58715#issuecomment-527625464
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar for some reason, now that I tried to run tests for unstable, they worked on standard platform. So I've dropped the patch that disabled the tests for non-musl platforms from the series.

Note that tests are still failing on non-musl for default.nix but that's not a regression since they failed before the bump too.
