From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinxHook: run @sphinxBuild@ in __sphinxRoot
Date: Fri, 25 Dec 2026 15:38:22 +0000
Message-ID: <607260.c8070099813@nixpkgs.nixlore.dev>
In-Reply-To: <607260@nixpkgs.nixlore.dev>
References: <607260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607260#issuecomment-8070099813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I validated this successfully unbreaks `python3.pkgs.python.doc`. Some more thorough testing is needed for other derivations using that hook (don't have time to do this now).
