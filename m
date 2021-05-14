From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell needs more documentation in the manual
Date: Fri, 14 May 2021 16:16:45 +0000
Message-ID: <58624.c841345453@nixpkgs.nixlore.dev>
In-Reply-To: <58624@nixpkgs.nixlore.dev>
References: <58624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58624#issuecomment-841345453
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very quick comment, as a datapoint for the mindset that resulted in needing documentation for `mkShell`:
When I originally posted this I had much less of an understanding of Nix, Nixpkgs, and the surrounding things in general.
The difficulty of understanding mkShell came from not having an understanding of `nix-shell`'s special (citation needed - I still can't explain it with certainty) behaviour, combined with a lack of understanding of `mkDerivation` and how `mkShell` relates to it.  These are probably the things that would need to be explained to the level of making sense of `mkShell`. I was also significantly less comfortable going to the source code for answers. I now personally have a much clearer understanding of `mkDerivation` and the inner workings of nix, and so the behaviour of `mkShell` is also clearer.
