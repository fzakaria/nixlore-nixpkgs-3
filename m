From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 14.0.0 -> 15.2.0, python3Packages.janome: init at 0.5.2
Date: Sat, 12 Dec 2026 16:20:09 +0000
Message-ID: <600440.c7655436202@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440#issuecomment-7655436202
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212162009.fRholXh_-zu_wbuMbWPbwSQGsowqzgeAq7QR0JnJeZI@z>

`withTransliteration` would make sense if we had more than just jp<->romaji. I guess OpenCC does actually count as such? And it IIRC ships some rather hefty lookup tables too so gating them both behind the same flag might actually make sense?

Tested the new functionality and confirmed it ~works (messes up some words here and there but that's not in scope for this PR anyway)
