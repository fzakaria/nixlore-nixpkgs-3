From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Sat, 30 Jan 2016 11:17:07 +0000
Message-ID: <12516.c177151568@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-177151568
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please be more specific about issues in slim concerning systemd. I am unaware.
It makes little sense to stop using a piece of working software (to whatever degree) as the result of an abandonment by it's developers.
I do not think that the slim documentation or tracker is a new issue.
Lets not reason that making an important decision within nixpkgs should be made to follow (with all due respect) what another distribution is doing.

On a side note, it looks like @edolstra commited something which fixed something or other related to slim.

At this point I would like to see sddm as the default display manager. It is just not robust enough yet imho. If Plasma workspaces 5 becomes the default desktop; sddm really should be the default due to the fact that the kde developers are recommending it. From my experience, I think that Plasma work spaces 5 is about one release away from being feature complete enough to become a suitable replacement for the current default kde version 4 in NixOS.
As far as sddm. I do not think it should be proposed yet. And I guess that in the interim lightdm is a good choice as a replacement for slim.
