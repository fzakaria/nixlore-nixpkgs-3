From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: use relative symlinks for mailq and newaliases
Date: Sun, 28 Feb 2016 08:55:47 +0000
Message-ID: <13536.c189822556@nixpkgs.nixlore.dev>
In-Reply-To: <13536@nixpkgs.nixlore.dev>
References: <13536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13536#issuecomment-189822556
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

once you build it, it won't help passing that flag :) You can `rm result && nix-store --delete /nix/store/mf409pamid2m3ria2hjfi3nyz1sij6p5-postfix-3.0.3`
