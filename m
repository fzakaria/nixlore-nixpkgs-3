From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: fix build
Date: Wed, 16 Dec 2026 10:25:31 +0000
Message-ID: <603137.c7767319474@nixpkgs.nixlore.dev>
In-Reply-To: <603137@nixpkgs.nixlore.dev>
References: <603137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603137#issuecomment-7767319474
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp, CC-ing you as you introduced this `symlinks` argument.

I'm not particularly pleased with my fix here, but I couldn't think of anything less bad. We could try to rename `symlinks` to something less likely to conflict with another package, but that seems like a losing battle.
