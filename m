From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: thunderbird + enigmail not able to interact with gpg agent due to non-gui pinentry
Date: Mon, 04 Nov 2019 17:47:33 +0000
Message-ID: <72765.c549468910@nixpkgs.nixlore.dev>
In-Reply-To: <72765@nixpkgs.nixlore.dev>
References: <72765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72765#issuecomment-549468910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like that code `nixpkgs/nixos/modules/programs/gnupg.nix` needs to be updated to take into account xfce-4-14.

It should be handled by the `xserverCfg.enable` condition.

Forgot about also needing https://github.com/NixOS/nixpkgs/commit/7240566f74ffe0112e439dc971d655634d47a2dd for `gnome3` frontend.
