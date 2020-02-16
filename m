From: "kyrias" <kyrias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter: 3.11 -> 3.12
Date: Sun, 16 Feb 2020 13:00:59 +0000
Message-ID: <79959.c586703691@nixpkgs.nixlore.dev>
In-Reply-To: <79959@nixpkgs.nixlore.dev>
References: <79959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79959#issuecomment-586703691
X-GitHub-Login: kyrias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hinted TTFs are just run through the FreeType2 ttfautohint, rather than being manually hinted.  For Linux I would tend to prefer letting FreeType2 do its autohinting instead, both so that you get the choice yourself, and as you might be running a newer version with improved autohinting.

We could certainly distribute the other variants as well however, since people might indeed have uses for the other variants.
