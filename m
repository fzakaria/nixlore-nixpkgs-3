From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 16:39:13 +0000
Message-ID: <6883.c84388677@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84388677
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the `kdeApps` maintainer, I strongly oppose your second suggestion. The `kde4` expressions have not been actively maintained in more than a year. The correct thing to do is remove the references to `kde4` from `kdeApps`. I have not done this yet because it will happen automatically over the next upstream release cycle, as upstream migrates everything to KDE Frameworks 5. (Actually, it looks like it may take two upstream releases.)

I cannot reproduce the application styles issue you mentioned. Can you open a separate issue for us to discuss that?
