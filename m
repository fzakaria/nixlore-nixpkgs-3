From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Thu, 19 Jun 2014 22:30:12 +0000
Message-ID: <1960.c46625385@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-46625385
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've discussed the docs via mailing list and the consensus is that there should be a clear and definite difference between a manual and a wiki. One should be set in stone and the other shouldn't. The general open source software wiki is ment for certain aspects that may not fit in to a manual, things that maybe subject to immediate change.

I personally don't mind the idea of a central docu/wiki solution (perhaps certain sections should only subject to change when a major overhaul occurs), but then again the distinction is that the manual is ment to be very pedantic in it's approach, to teach people about the whole process of what nix does in the background as well as the commands and the explanations of what they do.

It would be a pain to everytime "parse" all that text with your eyes if you just wanted to quickly install nixos via terminal  and needed to read the procedure quickly just to be sure. That means that `wiki/Installing_NixOS` could be much more brief with the specifics and give you some hints and tips on what to do with the install, how to do it in several methods, test unstable settings, and so forth (beneath the "Quick Install" guide, ofc).

Therefor it is definetly beneficial to keep them both separate. Plus we get to complain to the authors when somethings wrong, instead of changing it our selves. Get those jabbing sticks ready...!
