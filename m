From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-developer-bin: fix hashes
Date: Tue, 12 Jul 2016 08:28:32 +0000
Message-ID: <16860.c231972571@nixpkgs.nixlore.dev>
In-Reply-To: <16860@nixpkgs.nixlore.dev>
References: <16860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16860#issuecomment-231972571
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    Whether or not to include unstable packages?

Clearly we don't want unstable packages. While `firefox-developer-bin` could be made stable i don't want to waste anybodies time with commenting on this. i'll move `firefox-developer-bin` to [nixpkgs-mozilla](https://github.com/garbas/nixpkgs-mozilla) and keep it updated there.

> ```
> Whether or not to move firefox-bin, thunderbird-bin, oraclejdk, flashplayer, and other binary packages to some other repository?
> ```

i think we will continue to have binaries in nixpkgs. except if somebody is willing to do all the work for no real practical reason.

>    Whether or not to move generate_sources.rb and other code generators to some other repository?

i'm trying to generalize update path in [nixpkgs-mozilla #4](https://github.com/garbas/nixpkgs-mozilla/pull/4). maybe something similar could be considered for nixpkgs /cc @edolstra
