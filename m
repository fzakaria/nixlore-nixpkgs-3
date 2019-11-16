From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS RPi4 after reloading new config would still keep things from the installer config
Date: Sat, 16 Nov 2019 18:53:40 +0000
Message-ID: <73487.c554664133@nixpkgs.nixlore.dev>
In-Reply-To: <73487@nixpkgs.nixlore.dev>
References: <73487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73487#issuecomment-554664133
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Another update, seems like `populateRootCommands` in `sd-image.nix` is never used?~~
