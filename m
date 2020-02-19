From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Wed, 19 Feb 2020 17:15:46 +0000
Message-ID: <80379.c588335723@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-588335723
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re https://hydra.nixos.org/build/113055208 nixos:release-20.03:nixos.tests.docker-tools.x86_64-linux

I've checked the `nixos/tests/docker-tools.nix` and it works ok locally. On hydra, it has the status `Aborted: cannot connect to ‘root@edcd58f5.packethost.net’: ssh: connect to host edcd58f5.packethost.net port 22: Connection timed out `, so, I guess it's some timeout, but not sure where to look for it...

Seems like it works okay in newer builds like https://hydra.nixos.org/eval/1571285
