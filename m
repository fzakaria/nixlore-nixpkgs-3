From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Mon, 08 Feb 2016 14:36:36 +0000
Message-ID: <7701.c181398804@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-181398804
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: darwin seems a Pandora's box ATM, and it's rather difficult to work on that without a corresponding machine. For the two linux platforms it _might_ be viable &ndash; the number of broken builds [is comparable to master](http://hydra.nixos.org/jobset/nixos/closure-size) &ndash; but beware there is still likely to be some amount of new runtime-only issues. Also, some UX questions related to #12779 aren't fully settled ATM, I think.

It's possible we will resolve all blockers within two weeks but still, my feeling is that it would be better to give such a massive change a couple of months in unstable/master &ndash; one thing is being ready for "unstable" and another one is being ready for "stable". So far only a handful of people have done larger testing AFAIK. If we want to make a well-tested release soon (in March), then probably better without this branch. (So far the interval progression is 6, 8, 9 and planned 6.)
