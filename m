From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 23:09:47 +0000
Message-ID: <602306.c8167341793@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-8167341793
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228230947.BivACM5IMIekf7Ew43ES4HLwY-rF_SsxKqQkjaXPhds@z>

> When I tried this out of curiosity, I found that P-521 had >2.5x signs/sec and >1.2x verifies/sec compared to P-384 :p (no clue why, I'm probably an outlier)

It's probably because P-521 uses a Mersenne prime ($2^{521}-1$).
