From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/boot/initrd-openvpn: New openvpn options for initrd
Date: Mon, 24 Jun 2019 03:33:41 +0000
Message-ID: <63165.c504844421@nixpkgs.nixlore.dev>
In-Reply-To: <63165@nixpkgs.nixlore.dev>
References: <63165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63165#issuecomment-504844421
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this - I don't have a need for it, but it looks like the right thing to do.

The only thing that concerns me is stuff that messes around with initrd without a test. Something basic would be fine as long as we are sure that enabling this doesn't break booting.
