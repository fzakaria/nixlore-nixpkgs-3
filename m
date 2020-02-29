From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Sat, 29 Feb 2020 16:13:40 +0000
Message-ID: <79877.c592961178@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-592961178
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately I think it would be possible to have a better implementation of this, but for now I think this is the best we can reasonably do as a small step towards better such error messages. This change is rather forgiving too, merging it doesn't cost us anything really, and we can also revert it later without any repercussions, potentially replacing it with something better. This change seems worthwhile, but not perfect, to me.

For now I won't be doing a re-architecting of nixpkgs for this, nor will I be writing an C++ implementation with above-mentioned problems.
