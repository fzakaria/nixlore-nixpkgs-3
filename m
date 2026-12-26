From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinygrad: 0.14.0 -> 0.15.0
Date: Sat, 26 Dec 2026 20:27:00 +0000
Message-ID: <607577.c8102518855@nixpkgs.nixlore.dev>
In-Reply-To: <607577@nixpkgs.nixlore.dev>
References: <607577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607577#issuecomment-8102518855
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tinygrad` failure on Darwin is due to `python3Packages.fakeredis` and `microsoft-gsl`.

I'm going to give you a LGTM anyway and we can follow up later on Darwin.
