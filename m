From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add composable variant of builtins.path
Date: Wed, 07 Feb 2018 15:03:29 +0000
Message-ID: <34699.c363796540@nixpkgs.nixlore.dev>
In-Reply-To: <34699@nixpkgs.nixlore.dev>
References: <34699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34699#issuecomment-363796540
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we need composable filtering for `callCabal2nix` (the original motivation behind `cleanSourceWith`) and we need to be able to specify the `name` for nix-illegal paths (the original motivation behind me adding `builtins.path`).
