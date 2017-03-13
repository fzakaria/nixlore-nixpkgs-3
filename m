From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XMonad + contrib/extras, not working(?)
Date: Mon, 13 Mar 2017 21:18:31 +0000
Message-ID: <23545.c286246964@nixpkgs.nixlore.dev>
In-Reply-To: <23545@nixpkgs.nixlore.dev>
References: <23545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23545#issuecomment-286246964
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so it has taken me a few days to figure this out but the solution is dead simple:
Don't install another instance of XMonad into your user environment :D
Somehow I had managed to do so...
