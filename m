From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Tue, 28 Apr 2020 14:02:55 +0000
Message-ID: <81172.c620627687@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-620627687
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A different question are `IPMasquerade` in `systemd-networkd`: It does not use the `iptables` binaries but uses a library. Will it still work? cc @flokli
> 
> Looks like it's not: [systemd/systemd#13307](https://github.com/systemd/systemd/issues/13307)

I consider this a blocker for the switch. However there is a good chance someone from Redhat or Debian might provide an upstream patch.
