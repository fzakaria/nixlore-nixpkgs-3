From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] django_raster: 0.2 -> 0.3
Date: Thu, 25 Aug 2016 13:33:40 +0000
Message-ID: <17963.c242387374@nixpkgs.nixlore.dev>
In-Reply-To: <17963@nixpkgs.nixlore.dev>
References: <17963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17963#issuecomment-242387374
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the order of the overrides relevant, and is it correct here? We first need to give it the right `pythonPackages` set, and then override that derivation to fix the name. I didn't know you could override the original function after `overrideDerivation` was used. If that's the case then I guess it's fine.
