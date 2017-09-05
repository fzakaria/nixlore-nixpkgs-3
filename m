From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't run ("libGL error: failed to load driver: swrast")
Date: Tue, 05 Sep 2017 21:35:31 +0000
Message-ID: <25957.c327310444@nixpkgs.nixlore.dev>
In-Reply-To: <25957@nixpkgs.nixlore.dev>
References: <25957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25957#issuecomment-327310444
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add one more to the list of people for whom @qrvaelet's suggestion worked like a charm after a reboot; I was getting a "Pins potentially out-of-date, rebuilding..." message followed by some "read only filesystem" errors as Steam tried to modify a Nix store path. This is on an XPS 13 2-in-1 i5-7Y54.
