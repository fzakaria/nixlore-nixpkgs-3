From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 20 Feb 2018 15:49:13 +0000
Message-ID: <20649.c367020937@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-367020937
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, how will upstream deal with security issues? Using uuid to refer to dependencies is the same as using git submodules, or Python's pip freeze which should absolutely not be done for libraries.

Sorry I can't follow you here. `uuid`s are for package _names_, not package versions, so you can upgrade.

(The youtube video I was referring to is [this](https://www.youtube.com/watch?v=-yUiLCGegJs), this is a slide with the feature highlight ![2018-02-20-163827_794x407_scrot](https://user-images.githubusercontent.com/8214542/36433449-ce70bec8-165c-11e8-9640-3c3541b8ce26.png))

> > they said part of the idea was taken from nixos

> Nix uses a hash for the outputs. Pkg3 uses them for the inputs, for which Nix uses variables.

They say this at 7:15. I think they say this just because once a package is installed is never touched again, not sure if there's anything more than this. 

edit: maybe we can get in touch with @KristofferC
