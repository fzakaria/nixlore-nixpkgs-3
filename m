From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Sat, 26 Dec 2026 22:17:02 +0000
Message-ID: <604293.c8104614558@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#issuecomment-8104614558
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226221702.Wet_Wz2zvZmp4ZIpSxMQ5CxiHDqqK8yAfbFFy278WA8@z>

I'm sorry, but your tone is coming across as excessively aggressive, and I get the feeling that you're intent on not cutting me any slack for some reason. I've been as forthcoming as I can, trying to explain my reasoning for what is my first contribution, as I mentioned from the start, and I feel like your behaviour has simply been rude from the get-go.

You mentioned not having the time to work on this, but every slight deviation in what I have done, every change that you don't view as flawless, you just seem to take personally and shut down anything I have to say in response. I never pretended my work was perfect, and I've been very open about wanting to learn from you, but I won't stand there and just receive all this pent-up aggression from you while pretending that it's all fine and respectful.

I'll put your comments back, but I'd like you to recognise that the flags initially came from their repo, regardless of what comments you might have added along the way. I personally don't think that adding comments to a piece of code that was taken from elsewhere, instead of simply mentioning its origin, adds anything of value to the file.

As for what you're calling a "revert commit", I did indeed read the contributions guideline, and it isn't a revert commit. I agree that I could have amended the previous commit and force-pushed, but simply including "revert" as a verb in the commit message doesn't make it a revert commit, so there's no need to berate me.

So, all in all:

- I'll add comments back in to "give the flags a reason to exist", while also including a note indicating their origin for future clarity
- I'll hold off on adding myself as a maintainer for the module and the tests until I make a contribution to that as well
- The source for the `fetchurl` is now linked, and I'll just assume the way I did it is acceptable
- The commit history will be rewritten in order to keep "doing things clean around here"

I would ask you whether you agree with this, but as I have mentioned, I do not appreciate the exchanges that we've had up until now, so I'd prefer we keep things brief and to the point, so that we can quickly reach something we can both agree on in order to get this package working again.
