From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Wed, 20 May 2020 11:16:22 +0000
Message-ID: <81418.c631410946@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-631410946
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set up a little tool to show which of the Kali packages by category are installable through nix: https://jjjollyjim.github.io/arewehackersyet/index.html

It relies on the mappings being made manually: PR [here](https://github.com/JJJollyjim/arewehackersyet/blob/master/kali-tools.nix) if you find one that actually is packaged.

You could also import default.nix to install the sets of packages yourself, though not many of them exist yet :)
