From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Sat, 30 Sep 2017 15:15:00 +0000
Message-ID: <29954.c333314988@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#issuecomment-333314988
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Thanks for the comprehensive explanation, that explains why `$out` works in preBuild but not in makeFlags. :)

Also I forgot I should mention that my main concern is breaking any currently successful builds of lua packages (even though that seems unlikely). I would have tested building all lua packages if it weren't for my currently low disk space and low powered machine. I can probably get around to testing building of all the lua packages at some point if no one else does, when or if I get access to another slightly better machine.
