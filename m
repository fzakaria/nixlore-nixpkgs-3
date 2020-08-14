From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Fri, 14 Aug 2020 11:19:03 +0000
Message-ID: <51258.c674026113@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-674026113
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this run on the server or the client?

client

> Should the server_endpoint_ip be the public IP of the server or the tunnel endpoint?

`server_endpoint_ip`: the public IP of the server
`gateway_ip`: the ip of your router
`interface`: the physical interface, e.g. `wlp3s0`

PS: I just realised that `dev <interface>` is optional and would personally recommend to not specify it.
