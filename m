From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port 2015-11-10 -> 2016-04-18
Date: Sun, 04 Sep 2016 14:08:04 +0000
Message-ID: <18228.c244605456@nixpkgs.nixlore.dev>
In-Reply-To: <18228@nixpkgs.nixlore.dev>
References: <18228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18228#issuecomment-244605456
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry I won't submit a service only I'm using and testing... That would be silly :)

Well, to be honest, I have a mountain of packages I'm keeping from submitting since I already have held back PRs over lack of interest... That's to say, if plan9port wasn't already in nix, I wouldn't have bothered with all of this.

As for the whole _post-plan9_ \ _post-unix_ thing, my personal last standing interests are sam, sam's command language and rc shell. As such, I'm taking an interest in the following:
1. https://github.com/martanne/vis vi + sam commands with syntax highlighting.
2. https://github.com/deadpixi/sam updated standalone sam.
3. https://github.com/rakitzis/rc standalone rc shell with some very lively forks.

As for acme/plumber, I'm stuck curating an acme driven (ide\gui) project ( https://github.com/RamKromberg/mangoripper ) so I can't break away from the p9p stack right now. Luckily, it's a deadend project since the client refuses to switch to a web driver - I even prototyped some Agouti examples he rejected. So, that leaves me only patching acme and sam for my own sanity while waiting for the servers to wall it up with javascript. In the meantime, I'm keeping nixpkgs up-to-date with the latest p9p.

Not a bad deal for all parties involved I guess :D

Regardless of all that, thanks for merging :)
