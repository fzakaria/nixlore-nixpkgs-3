From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 23 Sep 2017 05:58:34 +0000
Message-ID: <29290.c331613142@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331613142
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was referring to things like how in the issue I linked to about xmonad it appeared to be the config file, ~/.xmonad, hanging around that was causing the problem so it seems like sometimes one does need to manually clean things. At least this is my current hypothesis to explain why the fact that xterm freezes after loading could be due having once built gdm or PackageKit or whatever else. Otherwise, I truly have no idea what's going on here.
