From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Fri, 05 Dec 2014 16:23:22 +0000
Message-ID: <5194.c65813417@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65813417
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding it on the NixOS level also doesn't help folks using Nixpkgs elsewhere (which I presume is why `makeFontsConf` is used in fontconfig now). We have several mass-rebuilds in staging anyway, let's just bite the bullet and do it.
