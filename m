From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Fri, 20 Feb 2015 13:18:18 +0000
Message-ID: <6390.c75236327@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-75236327
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expecting every Haskell developer on Nix to work inside of `nix-shell` all the time seems like a rather severe restriction, IMHO. I don't really understand the intricacies of the Darwin stdenv, so maybe there are compelling technical reasons for this choice, but as far as the Linux side of things is concern, we certainly don't have this limitation; `ghc` is intended to "just work"  regardless of the environment in which you call it.
