From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] stdenv: support __structuredAttrs, opt-in per package
Date: Fri, 25 Jun 2021 18:06:14 +0000
Message-ID: <85042.c868742707@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042#issuecomment-868742707
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note though that  NixOS/nix#4770 seems to only need a final approval from Eelco :) 

The other question is whether we can get this backported somehow, otherwise you'd need `nixUnstable` to properly debug packages using `__structuredAttrs = true;`.
