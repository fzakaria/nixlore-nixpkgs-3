From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: no longer parses a `.drv` file
Date: Mon, 28 May 2018 22:07:15 +0000
Message-ID: <39319.c392610019@nixpkgs.nixlore.dev>
In-Reply-To: <39319@nixpkgs.nixlore.dev>
References: <39319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39319#issuecomment-392610019
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like the same as https://github.com/NixOS/nix/issues/1958 (which is not actually macOS-specific).

From that discussion, the actual issue is:

> nix-shell interprets its argument as a derivation only when it is a store path
