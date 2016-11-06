From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update to systemd-232!
Date: Sun, 06 Nov 2016 21:35:59 +0000
Message-ID: <20156.c258712621@nixpkgs.nixlore.dev>
In-Reply-To: <20156@nixpkgs.nixlore.dev>
References: <20156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20156#issuecomment-258712621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simple nixpkgs part of the WIP: 0d3981941e6b8. I don't think I can really finish it anytime soon.

Many tests are failing with systemd-journald complaining `Failed to create notify socket: Protocol not supported`, maybe due to https://github.com/systemd/systemd/issues/4575. It's well possible some other problems are there as well, but some tests did succeed for me.

For now it might be best to find and apply security-only patches &ndash; we probably don't want systemd-232 in 16.09 anyway.
