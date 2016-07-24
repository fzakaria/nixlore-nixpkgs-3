From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xterm: Enable DEC Locator Mode"
Date: Sun, 24 Jul 2016 16:57:56 +0000
Message-ID: <17234.c234788418@nixpkgs.nixlore.dev>
In-Reply-To: <17234@nixpkgs.nixlore.dev>
References: <17234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17234#issuecomment-234788418
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra I'm pretty sure that i3 has nothing to do with it, actually - it simply spawns the xterm with the options I pass to it: `xterm -bg grey18 -fg grey90`.

I noted that I start xterm via i3 because I couldn't reproduce the issue with starting the xterm from another  xterm - could be coincidence, though. I do not believe that i3 has anything to do with it!
