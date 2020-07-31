From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Fri, 31 Jul 2020 21:39:41 +0000
Message-ID: <81815.c667389448@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-667389448
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really only for convenience, apparently packs of SPC files (SNES music code) are usually in the RAR format. I have open issues for those problems:

- licensing of used tools/libraries, including unrar: bazzinotti/snestracker#59
- path: bazzinotti/snestracker#60
- problems with our default hardening flags: bazzinotti/snestracker#68
