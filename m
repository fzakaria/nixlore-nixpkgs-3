From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix method for dynamic resource allocation (CPU cores, PCI devices)?
Date: Mon, 23 Nov 2015 10:35:59 +0000
Message-ID: <11217.c158900577@nixpkgs.nixlore.dev>
In-Reply-To: <11217@nixpkgs.nixlore.dev>
References: <11217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11217#issuecomment-158900577
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix doesn't handle anything at runtime (well except nixos tests). It's limited to build/configure time.

It's a hard problem to solve without too much abstraction, http://mesos.apache.org/ is one of the solutions (not sure it supports PCI network devices, but I'd imagine it does).
