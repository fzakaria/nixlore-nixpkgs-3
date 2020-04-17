From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: substitute iptables for compat under nftables
Date: Fri, 17 Apr 2020 21:09:33 +0000
Message-ID: <84949.r395774353@nixpkgs.nixlore.dev>
In-Reply-To: <84949@nixpkgs.nixlore.dev>
References: <84949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84949#pullrequestreview-395774353
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:+1: for moving towards nftables! Can we use `config.networking.firewall.package` instead of hardcoding the package name?

Also, there's another reference to `pkgs.iptables` further down in `nat.nix`, shouldn't it be replaced as well?
