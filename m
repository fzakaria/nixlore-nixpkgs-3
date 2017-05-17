From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nikola: init at 7.8.4
Date: Wed, 17 May 2017 20:09:33 +0000
Message-ID: <25849.c302217347@nixpkgs.nixlore.dev>
In-Reply-To: <25849@nixpkgs.nixlore.dev>
References: <25849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25849#issuecomment-302217347
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine its an applicationt/tool, but in order to use it you need to write Python code, for which you need an environment where all libraries are compatible with eachother. Therefore, at least within Nixpkgs, its location is in `python-packages.nix`.
