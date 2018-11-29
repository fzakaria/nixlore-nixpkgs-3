From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU Octave has lost its GUI?
Date: Thu, 29 Nov 2018 16:40:20 +0000
Message-ID: <33160.c442903956@nixpkgs.nixlore.dev>
In-Reply-To: <33160@nixpkgs.nixlore.dev>
References: <33160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33160#issuecomment-442903956
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvm I merely needed to use `nix-env -f '<nixos-unstable>' -iA octaveFull` to get GNU Octave 4.4.1 with a GUI.
