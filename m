From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep-base: remove unused libgcrypt
Date: Sat, 19 Dec 2026 17:44:35 +0000
Message-ID: <603843.r6425329122@nixpkgs.nixlore.dev>
In-Reply-To: <603843@nixpkgs.nixlore.dev>
References: <603843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603843#pullrequestreview-6425329122
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm given the autoconf code, and diffoscope reports no meaningful differences other than `NIX_GNUSTEP_SYSTEM_LIBRARIES` and `NIX_GNUSTEP_SYSTEM_TOOLS`, which makes sense to remove. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
