From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Wed, 19 Jul 2017 14:58:22 +0000
Message-ID: <24137.c316414747@nixpkgs.nixlore.dev>
In-Reply-To: <24137@nixpkgs.nixlore.dev>
References: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137#issuecomment-316414747
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed my configuration quite a bit since reporting but as is I'm using the same `LD_LIBRARY_PATH` hack on NixOS 17.03, but specified in global `configuration.nix`. I can only suspect I had something similar previously and failed to mention that in the initial report. Apologies for that.
