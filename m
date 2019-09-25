From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mailspring
Date: Wed, 25 Sep 2019 15:39:39 +0000
Message-ID: <69027.c535082786@nixpkgs.nixlore.dev>
In-Reply-To: <69027@nixpkgs.nixlore.dev>
References: <69027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69027#issuecomment-535082786
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy @tyrion!  Apparently I missed this when I put together my own PR to add Mailspring :sweat_smile: @aanderse pointed me over here to collaborate on things if you'd like.

I haven't noticed any icon issues with the package I wrote, which leads me to believe it may be something caused by using a FHS environment.  I'm also on KDE, and had to enable Gnome's Keyring due to KWallet not having support for libsecret, so I included the same configuration options that existed for the Nylas Mail package
