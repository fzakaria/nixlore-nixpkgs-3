From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Tue, 08 Dec 2015 19:13:09 +0000
Message-ID: <11557.c162985631@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-162985631
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IANAL.

@dezgeg A) ~~This file~~ Any package you commit to the repo will be outdated no time. B) New contributors can add their names, that's a one line change ever. That's a lot better than packages. C) Counterexample: https://www.google.com/search?q=site%3Agithub.com+inurl%3Aauthors&oq=site%3Agithub.com+inurl%3Aauthors

@jagajaga copyright is not "init", and again, neither copyright nor authors is a package. Please update the manual to reflect what if you want to redefine those words.

@edolstra You do not need to declare your copyright to have it. Even if there was no copyright notice, you would still have the copyright for your contributions (or whoever "sponsored" the work in countries like the US).

>  Does this mean that anybody who ever made a commit is now a (co-)owner of the Nixpkgs copyright?

This is not new, they were before. Contributing implies licensing your code. I.e. the code in nixpkgs is and was owned by hundreds of people (or more?) but it all works b/c everyone is licensing their code under the MIT license.

> And what does that mean? E.g., can any contributor then relicense Nixpkgs?

No, the same way that you don't own the copyright to relicense anyone else's contributions (exceptions afaik are things like CLAs and public domain contributions but I'm unsure about the later). If you want to see this in practice I believe there was a lot of commentary when relicensing the kernel to gpl3 was discussed.
