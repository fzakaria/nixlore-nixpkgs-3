From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Tue, 08 Sep 2015 22:15:16 +0000
Message-ID: <9680.c138719188@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-138719188
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yeah, I've run into it before but it didn't bother me enough to formally open an issue until now.

@ttuegel Interesting. Do you have a starting point for me to read up on how this works by any chance? // Regarding the immutable sycoca db, how does it work with optional dependencies like kparts, kipi plugins, etc? Also, I looked at your branch---wow, you're doing awesome work!

Should we perhaps mark kde apps as conditionally broken e.g. `meta.broken = !config.services.xserver.desktopManager.kde4.enable` (probably invalid but I hope the idea gets across)?
