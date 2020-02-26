From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: fix exiv2.pc file
Date: Wed, 26 Feb 2020 04:36:34 +0000
Message-ID: <81091.r364618351@nixpkgs.nixlore.dev>
In-Reply-To: <81091@nixpkgs.nixlore.dev>
References: <81091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81091#pullrequestreview-364618351
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran into this while trying to package `qimgv`; the build would fail (due to `cmake` failing) because of the malformed `includedir` in `exiv2.pc`. Using this patch, `qimgv` now successfully builds!

Thanks for the quick action!

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
