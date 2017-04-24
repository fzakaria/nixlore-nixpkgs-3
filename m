From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plamashell does not load correctly [latest 17.03]
Date: Mon, 24 Apr 2017 20:32:35 +0000
Message-ID: <25087.c296813554@nixpkgs.nixlore.dev>
In-Reply-To: <25087@nixpkgs.nixlore.dev>
References: <25087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25087#issuecomment-296813554
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Yes, the base system is 17.03, but my user profile was on unstable with two kde-offending packages: `kde-gtk-config kdeconnect`. Removing them, fixed it.

From my POV, this can be closed, but I'm not sure if this is the intended behaviour or if it is a failure of isolating plasmashell from other packages.
