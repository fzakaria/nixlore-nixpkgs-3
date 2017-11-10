From: "be5invis" <be5invis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Fri, 10 Nov 2017 05:56:43 +0000
Message-ID: <31294.c343382034@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-343382034
X-GitHub-Login: be5invis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej There are a lot of packages here, and one of them is the Iosevka Term, in TTF: https://github.com/be5invis/Iosevka/releases, without wider glyphs.
The TTC files may contain glyphs from other Iosevka variants, which are **not accessable** from Iosevka Term (unless you provide explicit GlyphID).
