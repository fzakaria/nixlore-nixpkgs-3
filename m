From: "mightymouse2045" <mightymouse2045@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does not exist error
Date: Mon, 18 Dec 2017 16:35:58 +0000
Message-ID: <32808.c352480981@nixpkgs.nixlore.dev>
In-Reply-To: <32808@nixpkgs.nixlore.dev>
References: <32808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32808#issuecomment-352480981
X-GitHub-Login: mightymouse2045
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build cardano-sl a nix package - the instructions are run 'nix-shell' from within the folder I have downloaded. There is a default.nix file in there, it goes off and downloads everything and then fails with the error above - 'does not exist'.

I have just downloaded nixos and run it up in virtualbox, and voila everything works as expected and I get into a nix-shell prompt "[nix-shell:~/cardano-sl]$"

In Fedora 27 with a fresh install of nix I cannot get into the nix-shell it fails with the above error. This is my first time using nix.

I have tried running nix-shell with other nix packages and it fails the same way - so personally I think it is an issue with Fedora in some way, but I have not clue how to troubleshoot this at all,
