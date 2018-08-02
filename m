From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Thu, 02 Aug 2018 21:57:03 +0000
Message-ID: <44341.r142990900@nixpkgs.nixlore.dev>
In-Reply-To: <44341@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#pullrequestreview-142990900
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm pretty sure the config file options you added can simply be done through the `configFiles` option, they're not needed.
