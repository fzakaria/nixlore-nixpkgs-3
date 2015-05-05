From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Tue, 05 May 2015 18:37:25 +0000
Message-ID: <7659.c99173644@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-99173644
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -iA`channel-name`.pkgs.glib` does work already, regardless of being on a nixos or nixpkgs channel. That channel-name string is what you choose, which is good, because some people might want to have multiple channels at once.

Side note: that `pkgs` attribute within nixpkgs is used for `packageOverrides` magic, so I'm not exactly sure that `nixpkgs.pkgs` has exactly the same contents as `nixpkgs`.

EDITED: I'm sorry... I pressed some magic key combination by accident.
