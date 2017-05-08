From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation on finding/getting an editor after installation
Date: Mon, 08 May 2017 14:07:02 +0000
Message-ID: <25376.c299876645@nixpkgs.nixlore.dev>
In-Reply-To: <25376@nixpkgs.nixlore.dev>
References: <25376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25376#issuecomment-299876645
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for making editing text files easy, but I'm not sure what good it is to set EDITOR to something with a gui. I think a user that might need help with editing text files will install a desktop environment that presents it's default editor to the user by itself. On the other hand, a user might try to do something like
``sudo $EDITOR /etc/nixos/configuration.nix`` because they pasted it from some web page and unknowingly run gedit with root, making their system insecure.
