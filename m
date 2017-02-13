From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Mon, 13 Feb 2017 11:10:14 +0000
Message-ID: <22599.c279357606@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-279357606
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @veprbl; the GitHub built in wiki is not a great fit for what wants to be accomplished here.

I had in mind something similar to [@domenkozar's nix-cookbook](http://nix-cookbook.readthedocs.io/en/latest/). Each page even has an "Edit on GitHub" link at the top. There's probably nothing fundamentally challenging about getting unauthenticated on-site edits à la mediawiki on a site like that too if that's deemed necessary.

On a slight tangent, I wonder how easy it would be to get some automated testing of examples on a wiki. This might go part way towards addressing @copumpkin's, very valid, concerns about wiki maintenance. For example there could be a page about downgrading the DB schema in case of accidental upgrade, with some metadata which sets up a VM with a too-high schema version and the code on the wiki page is run and the correct schema version is verified. We have the perfect language for specifying these kinds of tests too!

Obviously this won't be applicable to many (most?) pages, but could be very handy for those willing to put the effort. Certainly this shouldn't be a requirement for adding content to the Wiki!
