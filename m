From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Fri, 14 Aug 2020 01:54:54 +0000
Message-ID: <51258.c673839893@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-673839893
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing this issue, and used `ip route add <server_endpoint_ip> via <gateway_ip> dev <interface>` to fix it.

IIRC, `openvpn` runs this command when you start it, how come `wg-quick` doesn't do it?
