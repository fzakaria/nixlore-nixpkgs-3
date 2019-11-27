From: "blogle" <blogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Wed, 27 Nov 2019 19:25:03 +0000
Message-ID: <74283.c559221144@nixpkgs.nixlore.dev>
In-Reply-To: <74283@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#issuecomment-559221144
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one thing I have noticed however, is that nix doesnt seem to have a way to configure the broadcast addr. so while I set the prefix, I still end up without a broadcast addr, at least as reported by `ifconfig`
```
ibp59s0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 2044
        inet 172.16.1.111  netmask 255.255.255.0  broadcast 0.0.0.0
...
```
