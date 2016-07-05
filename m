From: "kirushik" <kirushik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcplay: init at 2.0
Date: Tue, 05 Jul 2016 10:19:02 +0000
Message-ID: <16471.c230441225@nixpkgs.nixlore.dev>
In-Reply-To: <16471@nixpkgs.nixlore.dev>
References: <16471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16471#issuecomment-230441225
X-GitHub-Login: kirushik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Yes, sure.
That's mostly my "special preferences" in setting up a working environment.
I'm a heavy `i3wm` addict, and I like my GUI tools lightweight, mostly from XFCE (thunar, squeeze, ristretto) and Enlightment (terminology).

For such a setup I've completely failed to, say, make icons work in Thunar launched from i3. When I start XFCE DE, they are there, but if I start an i3 session — they're not, and I failed to figure this out (yes, I have tried to link icon folders in my configuration, but I should've made a mistake somewhere...)

`squeeze` archive manager (http://squeeze.xfce.org/) is not packaged for Nix, and given my troubles with icons, I didn't even want to think about all the funny issues which will pop up when I'd want to integrate squeeze operations in Thunar without full XFCE session...

That's where I've almost exhausted my "3-4 afternoons" time budget for installing a new OS on my laptop, and decided to go with something I understand better.
I cannot stress enough, that all those are (most probably) issues with my understanding of Nix, not the OS itself — and I will certainly give it another try in a year or so.
