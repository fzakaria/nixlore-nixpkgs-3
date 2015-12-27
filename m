From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygraphviz: init at 1.2
Date: Sun, 27 Dec 2015 15:03:38 +0000
Message-ID: <11969.c167419224@nixpkgs.nixlore.dev>
In-Reply-To: <11969@nixpkgs.nixlore.dev>
References: <11969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11969#issuecomment-167419224
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer when writing expressions like this I can recommend working on top of a checkout of unstable (check the nixpkgs-channels repo) or on top of a checkout of a (mostly finished) Hydra build, so you can use the cache for (most) dependencies.
