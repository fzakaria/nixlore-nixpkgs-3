From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Thu, 20 Apr 2017 16:35:30 +0000
Message-ID: <4155.c295804702@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-295804702
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even simpler: we could instead append `-m comment --comment "nixos-fw"` to each nixos-defined rule
