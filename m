From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 13 Feb 2016 19:58:51 +0000
Message-ID: <7701.c183744059@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-183744059
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With @dezgeg's changes and a couple of others I've made locally, I think we're good on Darwin. Or at least, not horribly broken. I haven't tested everything, obviously :smile: 

@ttuegel @domenkozar @vcunat I'd propose emailing the list, then just merging this and fixing things as we find them. The periodic merges back into `closure-size` are exhausting and I don't think it's sustainable to keep such a massive diff alive on its own without it eating up tons of time that could be spent doing other things. People (should) have no expectation of `master` being reliable, right?

cc @edolstra
