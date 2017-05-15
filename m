From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Mon, 15 May 2017 09:11:21 +0000
Message-ID: <25526.c301419729@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-301419729
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, we should probably add the [keymap VM tests](https://github.com/NixOS/nixpkgs/blob/a35ec5dda688f6eedbb281671ee11261c769610e/nixos/tests/keymap.nix) to the `tested` jobset after this is fixed, to ensure something like this would block a channel update.
