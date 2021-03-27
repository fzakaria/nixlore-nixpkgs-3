From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Sat, 27 Mar 2021 17:52:50 +0000
Message-ID: <12757.c808769441@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-808769441
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guix has a patch for this: https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/patches/glib-appinfo-watch.patch
I managed to port it to NixOS with a bit of `s///g`, I can clean it up a bit and open a PR if this is an acceptable solution.
