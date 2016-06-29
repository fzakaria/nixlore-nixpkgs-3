From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen after opening the lid when VirtualBox is installed
Date: Wed, 29 Jun 2016 22:52:46 +0000
Message-ID: <16609.c229513303@nixpkgs.nixlore.dev>
In-Reply-To: <16609@nixpkgs.nixlore.dev>
References: <16609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16609#issuecomment-229513303
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, on closing the lid (with VirtualBox enabled), the red thinkpad led on the back doesn't go into the expected slow pulsing mode and I head the fans don't stop. This indicates that the system isn't acutally suspending on closing the lid.

I have actually at least once found my machine closed and in a sleeve with a noisy fan and feeling pretty hot. This could be a bit dangerous, although I'm hoping the BIOS would have some functionality in place to auto poweroff if it gets too hot.

@zimbatm can you confirm this? Might be Gnome 3 specific though...
