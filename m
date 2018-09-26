From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adobe Blank selected over sensible fallback fonts
Date: Wed, 26 Sep 2018 09:45:00 +0000
Message-ID: <47213.c424653714@nixpkgs.nixlore.dev>
In-Reply-To: <47213@nixpkgs.nixlore.dev>
References: <47213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47213#issuecomment-424653714
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely an issue with pango (tested with `pango-view`, `firefox`, and `ibus`). Honestly, I don't know much about font architecture, but it was my impression that the actual selection of the font was managed by fontconfig and doesn't differ by platform. I also experienced the issue in `kitty`, for example, which uses `fontconfig` and `harfbuzz` directly afaik.
