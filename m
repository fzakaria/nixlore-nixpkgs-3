From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Mon, 17 Oct 2016 14:48:40 +0000
Message-ID: <9680.c254229383@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-254229383
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are no plugins in gwenview and no online exports available in spectacle.

I'm preparing a PR to add the KIPI plugins to gwenview, but all of Spectacle's optional dependencies are already included, and none of them has anything to do with online exports. Can you tell me what package provides this plugin?
