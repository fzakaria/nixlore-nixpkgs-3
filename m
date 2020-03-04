From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020.02.16 -> 2020.03.01
Date: Wed, 04 Mar 2020 09:50:31 +0000
Message-ID: <81474.c594424054@nixpkgs.nixlore.dev>
In-Reply-To: <81474@nixpkgs.nixlore.dev>
References: <81474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81474#issuecomment-594424054
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, see e1dd2c620b1a84c12676ccaaa2c59f446987830e.

Sorry, that's been my mistake, I somehow forgot about this :/

Rationale for the backport: most youtube-dl releases (including that one) have fixes for extractors and backporting releases ensures that youtube-dl on stable still will remain usable even if a site somehow changes its api during the next months.
