From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Tue, 02 Jun 2020 17:48:10 +0000
Message-ID: <88012.c637705900@nixpkgs.nixlore.dev>
In-Reply-To: <88012@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#issuecomment-637705900
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right, I should try to build locally for that. But the bot doesn't show all errors, since "checks passed" with it, although I was missing the '\'.
As for Github Actions, I didn't know those also run on this repository, why does this happens ? And you say the bot can build the package, but does it allow to later get this build on my pc to test it ? With Github Actions I can use cachix-actions which allows that.
And finally, yes, I tested the build and webbrowser ran fine. I also tested video and a webgl game. It was already working before anyway, just needed to make sure those little changes didn't break anything.
