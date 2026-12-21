From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 4.9.3 -> 4.10.0
Date: Mon, 21 Dec 2026 20:33:30 +0000
Message-ID: <605637.c7925717601@nixpkgs.nixlore.dev>
In-Reply-To: <605637@nixpkgs.nixlore.dev>
References: <605637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605637#issuecomment-7925717601
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we add an entry in `all-packages.nix` so that `fish.minimal` gets build and cached ?

I didn't remove fishMinimal, so it'll still be cached by that entrypoint.
