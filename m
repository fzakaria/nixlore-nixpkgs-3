From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add a ghcDefault pkgset, pointing to current default
Date: Sat, 22 Apr 2017 17:00:09 +0000
Message-ID: <25070.c296386924@nixpkgs.nixlore.dev>
In-Reply-To: <25070@nixpkgs.nixlore.dev>
References: <25070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25070#issuecomment-296386924
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I suppose we can leave it like that. Often there’s something like `inherit (haskell.packages) ghc802`, so I think it’s nice and consistent to have the default pointer in the same namespace as well, akin to `ghcHEAD`.
