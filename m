From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.daemonNiceLevel has no effect on nix-daemon
Date: Fri, 12 Jun 2015 11:39:03 +0000
Message-ID: <8303.c111464996@nixpkgs.nixlore.dev>
In-Reply-To: <8303@nixpkgs.nixlore.dev>
References: <8303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8303#issuecomment-111464996
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check `/etc/systemd/system/nix-daemon.service.d/overrides.conf`.
