From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: linux-compatible bin directory on macos
Date: Fri, 25 Dec 2026 01:14:06 +0000
Message-ID: <606839.r6502761155@nixpkgs.nixlore.dev>
In-Reply-To: <606839@nixpkgs.nixlore.dev>
References: <606839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606839#pullrequestreview-6502761155
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

code lgtm, same makeWrapper pattern bruno-bin already uses on darwin

nixpkgs-review-gha failed 3 times on aarch64-darwin with sandbox relaxed, it hangs in buildPhase, with sandbox false it finished fine

i dont have a mac so i cant run the wrapper myself, approving based on the code and your testing on aarch64-darwin

Reviewed-by: samirbgno <samirbgno@users.noreply.github.com>
