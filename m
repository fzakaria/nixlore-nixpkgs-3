From: "edmundnoble" <edmundnoble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System mostly broken after nix-channel --update
Date: Mon, 16 Jul 2018 01:30:06 +0000
Message-ID: <42831.c405133262@nixpkgs.nixlore.dev>
In-Reply-To: <42831@nixpkgs.nixlore.dev>
References: <42831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42831#issuecomment-405133262
X-GitHub-Login: edmundnoble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There really isn't an older generation of mine that it would be running, but regardless, the generation it's running is definitely the newest.

I would paste this, but as I've said my terminal has disappeared and I'm stuck with xterm and ~~snipping tool~~ suffice it to say, `nix-env --list-generations` reports that I'm running the "latest" generation as "current", which was created when I made this ticket.

(update)
I have also long since spun up a new VM, and now that I've run `sudo nix-channel --update`, I've noticed that the *exact* same thing has happened. I have no idea what to do. I tried updating to the newest nixpkgs version (18.09) and that also did nothing. I'm completely unable to install new or updated packages.
