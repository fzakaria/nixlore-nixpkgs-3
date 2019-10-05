From: "lhindir" <lhindir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos hardware.steam-hardware.enable should add the uinput module to kernelModules
Date: Sat, 05 Oct 2019 22:15:03 +0000
Message-ID: <70471.c538693426@nixpkgs.nixlore.dev>
In-Reply-To: <70471@nixpkgs.nixlore.dev>
References: <70471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70471#issuecomment-538693426
X-GitHub-Login: lhindir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanloutre I am also on nixos-unstable, and I have to run `sudo chmod 666 /dev/uinput` to get my Steam Controllers to work in games. They work without this in Steam, but they aren't recognized by *any* games I've tried until I make `/dev/uinput` read-writeable.

@cdepillabout Thank you for the `boot.kernelModules` tweak, that's much more declarative for now than what I've been doing. You mention only some games don't work? Could you list some that work without making `/dev/uinput` rw? Just curious. Thanks!
