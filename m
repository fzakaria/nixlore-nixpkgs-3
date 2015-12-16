From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy fails to load extensions with additional dependencies
Date: Wed, 16 Dec 2015 02:41:11 +0000
Message-ID: <11706.c164968290@nixpkgs.nixlore.dev>
In-Reply-To: <11706@nixpkgs.nixlore.dev>
References: <11706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11706#issuecomment-164968290
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich Just ran into this problem by rebasing onto a more recent nixpkgs, I see what you're talking about now. I'm working around it for now by adding the extra dependencies to mopidy's package, but I'll look into @domenkozar 's suggestion if I find time..
