From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: ICMPv6: RA: ndisc_router_discovery failed to add default route
Date: Fri, 29 May 2020 14:09:45 +0000
Message-ID: <89025.c635992709@nixpkgs.nixlore.dev>
In-Reply-To: <89025@nixpkgs.nixlore.dev>
References: <89025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89025#issuecomment-635992709
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the network is announcing RAs, and you manually configure a gateway, but don't ignore RAs (via the corresponding `sysctl`s), this is kinda expected.

Wouldn't ignoring RAs be a sensible default when manually configuring a gateway?
