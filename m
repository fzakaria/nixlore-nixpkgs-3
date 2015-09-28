From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Mon, 28 Sep 2015 09:27:04 +0000
Message-ID: <10001.c143689338@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-143689338
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self: we can remove the legacy `nixos/modules/services/hardware/80-net-setup-link.rules` when using systemd-networkd.
