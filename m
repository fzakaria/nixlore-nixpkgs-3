From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Tue, 27 Nov 2018 16:51:27 +0000
Message-ID: <48423.c442132432@nixpkgs.nixlore.dev>
In-Reply-To: <48423@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#issuecomment-442132432
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c, ...the proof-of-concept test is now replaced with something that's maybe more like what you were looking for?

@Infinisil, I made another module feature addition (allowing log levels to be specified as strings rather than numeric values only). Kept that as a separate commit -- 782dba9127bc66a737a98c865cd3bcf25b6162ea -- for ease-of-review.
