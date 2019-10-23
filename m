From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch causes my gnome wayland session to restart
Date: Wed, 23 Oct 2019 22:54:59 +0000
Message-ID: <71818.c545669733@nixpkgs.nixlore.dev>
In-Reply-To: <71818@nixpkgs.nixlore.dev>
References: <71818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71818#issuecomment-545669733
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@glasserc `nixos-unstable`, or just unstable, refers to the rolling nixos release, as opposed to the 6 months stable releases (eg. 19.09) (see https://nixos.wiki/wiki/Nix_channels for the different channels/releases).

On unstable we had `nixos-rebuild switch` consistently crash the session (https://github.com/NixOS/nixpkgs/issues/70954), even by switching to the same configuration. So in case you were running unstable I just wanted to give you a heads up that you might've hit a resolved issue. But seeing that you're running stable it looks like you're seeing a variant of the more generic and stubborn `nixos-rebuild switch` problem.
