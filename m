From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Mon, 28 Jan 2019 10:28:35 +0000
Message-ID: <53043.c458075078@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-458075078
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using this approach for some time now and would like to have it merged.
I agree that it would be ideal to have a proper solution the nixos way but would also like to point out that VPNs are used very differently.
The way i set this up currently is that you can freely start/stop the VPN systemd unit to enable/disable the VPN.

We would have to replicate something like this because for many VPN use-cases, people don't want to invoke nix just to enable/disable their VPN.
