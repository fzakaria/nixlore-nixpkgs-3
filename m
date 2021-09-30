From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override options of modules (documentation wanted)
Date: Thu, 30 Sep 2021 06:30:52 +0000
Message-ID: <16884.c930841410@nixpkgs.nixlore.dev>
In-Reply-To: <16884@nixpkgs.nixlore.dev>
References: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884#issuecomment-930841410
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as we would need to order option definitions

This seems to exists now as `mkOrder` and `mkOverride`.

One downside to use `mkOption { ... apply ...}` is that it doesn't work if the option you want to change already has an `apply`.
