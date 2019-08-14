From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.43.0 -> 1.44.5
Date: Wed, 14 Aug 2019 01:25:22 +0000
Message-ID: <65670.c521067335@nixpkgs.nixlore.dev>
In-Reply-To: <65670@nixpkgs.nixlore.dev>
References: <65670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65670#issuecomment-521067335
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew, 1.44.4 LGTM so far-- builds through inkscape/lilypond locally now \o/.

FWIW: https://gitlab.freedesktop.org/cairo/cairo/issues/370 -- I'm still building but even when that's done may only be able to report if things are dramatically impacted O:).  So if someone with sharper eyes or familiarity might wanna check we don't regress font rendering as some users encounter (unless using latest cairo git).

Also, as an experiment I've been rocking freetype w/o cleartype (to see how the default ("Harmony"?) rendering compares) so whatever I end up seeing re:subpixel behavior is likely not representative anyway....
