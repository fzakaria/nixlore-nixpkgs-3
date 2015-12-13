From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Sun, 13 Dec 2015 21:36:29 +0000
Message-ID: <11557.c164300225@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-164300225
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/11535 would be supported because you can add your companies name to `AUTHORS` as well. Further it would fix it cause there would be a place to put your name if your policy demands it, while there is none but the `COPYING` file right now.

If we do this it won't mean that everyone holds the copyright to every file. That's not how copyright works. It just says who is holding (any) copyright and who must be consulted for lets say re-licensing. If you don't want to consult everyone for such stuff you need some kind of CLA/CAA agreement signed by all devs.

I don't think that if there is a legal problem with one particular file a list of authors in the header would be enough to judge. These authors list may be incomplete or (more likely) contain obsolete entries. In such case there will always be an examine of all edits to find out who is actually responsible. That's what @silverhook wrote :-) :

> Personally, I still think that for the nixpks repo it would be easier and better to have people write their copyright notices in just the files that they edited (since they are supposed to add their name in the maintainers field under meta anyway).
> 
> But, yes, what you propose with the AUTHORS file would be OK as well.
