From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move wayland compositors in a separate module
Date: Sun, 30 Aug 2020 18:22:09 +0000
Message-ID: <53394.c683453228@nixpkgs.nixlore.dev>
In-Reply-To: <53394@nixpkgs.nixlore.dev>
References: <53394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53394#issuecomment-683453228
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to run gdm and Gnome without X on the system at all?

Didn't check, but likely not yet.

> For example, services.wayland.*. Right now they all live in programs.* and thus are harder to discover.

I'd also appreciate having something like `services.wayland.*`. Or rather something like `nixos/modules/services/x11/display-managers/default.nix` (`xsessionWrapper`) that each Wayland compositor module can reuse.
