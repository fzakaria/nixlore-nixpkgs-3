From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove libGLU_combined
Date: Thu, 14 Nov 2019 11:30:48 +0000
Message-ID: <73261.c553847705@nixpkgs.nixlore.dev>
In-Reply-To: <73261@nixpkgs.nixlore.dev>
References: <73261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73261#issuecomment-553847705
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I've reported an issue in `cabal2nix`. I didn't even know I was editing generated files that needed any coordination since I was just doing find & replace over all of nixpkgs.

The build marked as broken was fixed in https://github.com/NixOS/nixpkgs/commit/ff5f8918a41fd6fa2202d5ab696919b6a9a2833e
