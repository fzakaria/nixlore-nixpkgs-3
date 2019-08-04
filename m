From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: user, forwarding and local state dir
Date: Sun, 04 Aug 2019 15:20:23 +0000
Message-ID: <65878.r270502708@nixpkgs.nixlore.dev>
In-Reply-To: <65878@nixpkgs.nixlore.dev>
References: <65878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65878#pullrequestreview-270502708
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me but I don't use openvpn.
can it work without `net.ipv4.ip_forward`  ? or is like for firewalls and default to the secure version. 
what about ipv6 ?

Reviewed-by: teto <teto@users.noreply.github.com>
