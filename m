From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt5: 5.9.3 -> 5.10.0
Date: Wed, 10 Jan 2018 16:04:55 +0000
Message-ID: <33297.c356648240@nixpkgs.nixlore.dev>
In-Reply-To: <33297@nixpkgs.nixlore.dev>
References: <33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33297#issuecomment-356648240
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ttuegel do you have any Mac OS?

@bkchr No, I have only `x86_64-linux`.

> Does an extra qtXX set increase the memory usage by a significant amount? Other evaluations seem to be working fine right now.

@LnL7 It should not because there are not many packages.

I think we should leave the default Qt 5 version at Qt 5.9.x for now. I have two reasons; one is that Qt 5.9 is an LTS branch, the other is that KDE is still shipping fixes for Qt 5.9 and I suspect Qt 5.10 is going to break things that upstream doesn't even know about yet. I want to re-evaluate this stance after Frameworks 5.42, though.
