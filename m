From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Mon, 01 Sep 2014 23:08:26 +0000
Message-ID: <3548.c54096233@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548#issuecomment-54096233
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This whole work can be sped up by a lot if I receive timely and high quality feedbacks/reviews/design decisions/instructions.  Unfortunately the review queue currently is kind of a bottleneck when we're talking about these low-level stdenv related requests.

We have a special bottleneck related to stdenv, unfortunately, because
niksnut as the project leader often has an opinion on most stdenv 
changes and rarely has any time to review them…

> For example I'm waiting for review on #3783 and #3833.  From which #3833 is more important, if you want to help, please take a look on that one!  This pull depends on reviewing that one.  I already have everything in a good state on my machine, but getting the changes in is slow.

Will read in the morning.

> In my opinion, Nix as a community is a little bit closed.  I'm contributing for a long time now and in my opinion, I'm not just a simple guy sometimes adding one or two packages, I also fix more complex issues.  Still, I don't have commit rights or any positive feedback that my work is actually welcome.  Don't get me wrong, the end-result is very great and the product is of high quality, but contribution of big changes is very slow and frustrating.

What was good with the mailing list and patches is that it was for some reason more quickly obvious which people have a lot of outstanding patches… Mostly because on an ML it is only natural to ask about previous patches when sending a new one.

As you can see in IRC logs, I am currently nudging ikwildrpepper and niksnut to give more people commit access (it is well past time) — including you. Will ping him again next time he is online about progress in handling the list of people to consider…

Also, from the closed PR page, you can see that I tried to close (preferably via merging…) as much as possible recently, so in some cases I ask stupid questions. Sorry for that.

As for big changes… I can tell you that this is sometimes frustrating for all involved parties even when all the paticipants of a discussion have commit rights and a thousand of commits to NixPkgs each. Yes, it is a bit of a problem and no, I have no good idea what to do.

> @7c6f434c: So this kind of nudging without looking at the context, just asking if we can close this bug already are not helping to lower the frustration level.  I promise you, that if I decide to revoke one of my requests, I'll close them, as you can see in my history on this project.

From context I failed to see whether you are going to _only_ submit new pull requests on the same topic or also force-push something here. Sorry for that, my fault.
