From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: do not make media location world-readable on restart
Date: Wed, 23 Dec 2026 01:19:17 +0000
Message-ID: <606070.r6471561792@nixpkgs.nixlore.dev>
In-Reply-To: <606070@nixpkgs.nixlore.dev>
References: <606070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606070#pullrequestreview-6471561792
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm guessing the UMask only affects the files inside the dir, nice catch.

This looks fine to me and tests pass (and fail without the fix), but I'll wait for other maintainers to chime in too.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
