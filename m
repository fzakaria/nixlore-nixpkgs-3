From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-install cannot run unattended because interactive passwd
Date: Wed, 30 Nov 2022 16:19:14 +0000
Message-ID: <14312.c1332416940@nixpkgs.nixlore.dev>
In-Reply-To: <14312@nixpkgs.nixlore.dev>
References: <14312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14312#issuecomment-1332416940
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-install` has a `--no-root-password` flag.

A specific root password can be set declaratively using the relevant NixOS options.
