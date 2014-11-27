From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Thu, 27 Nov 2014 00:01:45 +0000
Message-ID: <5101.c64728296@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-64728296
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that log looks very good to me (I see no critical error). 3.17 is new enough, I think.

But from reading changelog of xserver-1.16.2, I suspect that bump might help. I wanted to get that bugfix into release this week anyway. I'll CC this issue in the commit, so you can find it during weekend.
