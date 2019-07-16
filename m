From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Tue, 16 Jul 2019 12:40:35 +0000
Message-ID: <58209.c511798794@nixpkgs.nixlore.dev>
In-Reply-To: <58209@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#issuecomment-511798794
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have an alternative implementation [here](https://github.com/xaverdh/nixpkgs/blob/dunst-config-alt/nixos/modules/services/x11/dunst.nix) using `symlinkJoin` (similar to how the `sway` and `way-cooler` modules do things). But at the cost of not being able to reuse the upstream systemd service file.
