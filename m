From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Fri, 03 Jul 2020 08:17:48 +0000
Message-ID: <84221.c653418316@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#issuecomment-653418316
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we ever get anywhere with networkd-as-default, maybe it would make sense to ship a network definition that matches on `en*` and `wl*` and enables DHCP on all of those to function as a "DHCP all the things" and a reasonable default.
