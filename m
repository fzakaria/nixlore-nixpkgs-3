From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to lock screen in xfce
Date: Mon, 11 Jul 2016 13:55:49 +0000
Message-ID: <16845.c231741292@nixpkgs.nixlore.dev>
In-Reply-To: <16845@nixpkgs.nixlore.dev>
References: <16845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16845#issuecomment-231741292
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is generally resolved by some kind of switch, but we have to add one. Something like `services.xserver.displayManager.xfce.screenLock` of `types.enum`...
