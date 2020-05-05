From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Tue, 05 May 2020 19:09:52 +0000
Message-ID: <78798.c624249923@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-624249923
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested, I've created https://github.com/balsoft/nixos-fhs-compat which implements this functionality as well as basic FHS support (yes, yes, linking stuff to `/bin` and `/usr/bin` etc). It's available as a flake and intended for use in nixos-containers and virtual machines specifically tailored for running stubborn executables and scripts without patchelfing them. I'm going to add a separate module that generates a container that does this and a simple command to run something in that container _soon_.
