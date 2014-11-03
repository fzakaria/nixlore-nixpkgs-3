From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: update to v3.14.10
Date: Mon, 03 Nov 2014 11:18:07 +0000
Message-ID: <4693.c61464760@nixpkgs.nixlore.dev>
In-Reply-To: <4693@nixpkgs.nixlore.dev>
References: <4693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4693#issuecomment-61464760
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flosse Does your printer require the binary driver?

yes, but it doesn't work neither with 2.14.4 nor with 3.14.10

> In general, hplip should not ever be updated unless you can test the binary driver. Most of the new printers require it, so updating won't add support for new printers unless it works, and it will break things for existing users otherwise.

oh...shame on me :-1: 
I'll try to have a look at it tonight. 
@ttuegel Can you give me some hints how I can test if the binary blob works? And maybe you also have some ideas why I get this printing error message `/nix/store/0pin4g5yslgggx2sxpq9qb00y454h0p5-cups-progs/lib/cups/filter/hpps failed`?
