From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables fails to restart after libvirtd gets started
Date: Tue, 22 Feb 2022 22:41:47 +0000
Message-ID: <88643.c1048281107@nixpkgs.nixlore.dev>
In-Reply-To: <88643@nixpkgs.nixlore.dev>
References: <88643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88643#issuecomment-1048281107
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the switch to `iptables-nft`, the `nftables` NixOS module should probably be revisited. I opened https://github.com/NixOS/nixpkgs/issues/161428 as a proposal.
