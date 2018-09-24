From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container forwardPorts get filtered
Date: Mon, 24 Sep 2018 00:10:20 +0000
Message-ID: <46975.c423858322@nixpkgs.nixlore.dev>
In-Reply-To: <46975@nixpkgs.nixlore.dev>
References: <46975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46975#issuecomment-423858322
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I played around a bit with the setup and yes it says filtered, but I mistaken that with "not open" basically, but it works, I can connect with the ssh client.

So my real problem is a deeper one, I have a openvpn client setup inside the container, but I need to connect to a port inside from the local lan.

the port says still filtered, but I think the container finds no route to the lan, not sure if I have to setup some SNAT rule.

Probably it's not nixos specific then.
