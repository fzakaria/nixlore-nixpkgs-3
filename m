From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake default install prefix is wrong
Date: Wed, 02 Dec 2020 21:03:08 +0000
Message-ID: <24215.c737493619@nixpkgs.nixlore.dev>
In-Reply-To: <24215@nixpkgs.nixlore.dev>
References: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215#issuecomment-737493619
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think usually you want to avoid mixing cmake files from legacy package managers with nix on non-nixos systems. Which is why I think this replacement was put into place. For the same reason programs are not reading /etc/ld.so.conf because they might pick up stuff that they were not meant to read.
