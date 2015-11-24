From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better dconf support, and removal from packages
Date: Tue, 24 Nov 2015 09:26:26 +0000
Message-ID: <11239.c159206145@nixpkgs.nixlore.dev>
In-Reply-To: <11239@nixpkgs.nixlore.dev>
References: <11239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11239#issuecomment-159206145
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar same as nixos? If the user wants dconf, the user will install it. If any other distro doesn't have dconf, also its applications won't save settings in dconf. I don't see any problem with nix packages in that regard.

EDIT: perhaps the only problem could be `GIO_MODULE`, but do you really want to add this variable to every glib package? I'm not sure.
