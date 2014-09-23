From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godoc works as CLI, but not as HTTP server
Date: Tue, 23 Sep 2014 15:12:03 +0000
Message-ID: <4218.c56535348@nixpkgs.nixlore.dev>
In-Reply-To: <4218@nixpkgs.nixlore.dev>
References: <4218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4218#issuecomment-56535348
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do, but I'm fine with someone beating me to the punch.

My problem is that it's very slow for me to work on these things, because my machine compiles slowly, and I have always had a lot of trouble trying to step through the derivation building process, which would be the only way for me to have a reasonable change/feedback loop time. I actually plan to open a ticket on this topic, because I have a plan for making interactive nix-build consistent with automatic nix-build, but I'm torn whether to do that first, or just work on godoc first.
