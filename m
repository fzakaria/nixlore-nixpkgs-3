From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Sun, 17 May 2020 01:52:55 +0000
Message-ID: <87979.c629730745@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-629730745
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i like the package set suggestion
i considered a `nixpkgs.sway.contrib` set, but dismissed it as i didn't realize the set as a whole could be discovered (i would prefer `grimshot` to not be burried in an opaque attribute)

to me the most important things are having a separate `pname` and/or `description` to be found with `nix search` (and secondarily found with `find nixpkgs/ -name "pname"`)

and as i'm not familiar with the other items in `/contrib` keeping at least those that have dissimilar dependencies/implementations separate seems nice so if i'm listed as a maintainer on `grimshot` i don't get pinged when something goes wrong with the python scripts
