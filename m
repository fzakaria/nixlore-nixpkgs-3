From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Designing a port-knocking NixOS module
Date: Fri, 31 Jul 2015 14:59:10 +0000
Message-ID: <8938.c126718902@nixpkgs.nixlore.dev>
In-Reply-To: <8938@nixpkgs.nixlore.dev>
References: <8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8938#issuecomment-126718902
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the issue is that the design of knockknock is to allow the person connecting to request which ports to open. That means you don't really get to configure ports on our side of things, unless we change the code, or try to create intersecting iptables rules.
