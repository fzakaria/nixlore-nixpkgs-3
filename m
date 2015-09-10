From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated atom to 1.0.10
Date: Thu, 10 Sep 2015 08:02:56 +0000
Message-ID: <9605.c139157350@nixpkgs.nixlore.dev>
In-Reply-To: <9605@nixpkgs.nixlore.dev>
References: <9605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9605#issuecomment-139157350
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbruce can you try running it like `nix-shell -p atom --pure --command "atom" -I <path to where nixpkgs folder with atom_1_0_11 is in>`
