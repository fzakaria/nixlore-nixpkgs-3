From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-containers unit options could use lists
Date: Mon, 30 Dec 2019 19:20:06 +0000
Message-ID: <76620.c569770004@nixpkgs.nixlore.dev>
In-Reply-To: <76620@nixpkgs.nixlore.dev>
References: <76620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76620#issuecomment-569770004
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `serviceConfig`'s attributes get put into the unit file verbatim.  

This would also be a systemd.services issue, not a Docker one.

Have you tried https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.prestop?
