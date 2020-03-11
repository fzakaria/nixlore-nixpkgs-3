From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.3.3 -> 20.0.1
Date: Wed, 11 Mar 2020 18:11:07 +0000
Message-ID: <82324.c597787195@nixpkgs.nixlore.dev>
In-Reply-To: <82324@nixpkgs.nixlore.dev>
References: <82324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82324#issuecomment-597787195
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat do you have a preference? It didn't sound like it (at least not a strong one) but just to be sure.

I didn't consider backporting but agree that using `19.3.5` for `20.03` might be a good idea. However, if we test `19.3.5` on `nixos-unstable` first there might also be the disadvantage that it won't land in `20.03` until the final release (due to 2x staging), which might also be undesirable (during the beta phase minor bugs would IMO be less problematic than after the final release).

Anyway, you have way more experience with this package so I'd like to leave the decision up to you (might also make sense to ask `@NixOS/backports`).
