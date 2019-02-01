From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: init
Date: Fri, 01 Feb 2019 19:30:40 +0000
Message-ID: <54693.c459840280@nixpkgs.nixlore.dev>
In-Reply-To: <54693@nixpkgs.nixlore.dev>
References: <54693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54693#issuecomment-459840280
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to try this PR out, it's just I don't know how to, as I am still pretty inexperienced with Nix. I tried adding my clone of your fork, checked out to appimage-tool, to my overlays.nix file (which looks like https://gist.github.com/437e361011def183f124f7eb00042643) but running `nix-env -f '<nixos-unstable>' -iA appimageTools` produces no output. Is this something to add to `packages = [ ... ];` under my user account in /etc/nixos/configuration.nix, or?
