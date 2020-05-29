From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: ICMPv6: RA: ndisc_router_discovery failed to add default route
Date: Fri, 29 May 2020 12:33:00 +0000
Message-ID: <89025.c635947359@nixpkgs.nixlore.dev>
In-Reply-To: <89025@nixpkgs.nixlore.dev>
References: <89025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89025#issuecomment-635947359
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This message is a warning coming from the kernel.

If the network is announcing RAs, and you manually configure a gateway, but don't ignore RAs (via the corresponding `sysctl`s), this is kinda expected.

Sounds like a WONTFIX to me.
