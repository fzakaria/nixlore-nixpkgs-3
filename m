From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerized Haskell app crashes: getProtocolByName: does not exist (no such protocol name: udp)
Date: Sun, 28 Aug 2016 07:32:39 +0000
Message-ID: <18038.c242960935@nixpkgs.nixlore.dev>
In-Reply-To: <18038@nixpkgs.nixlore.dev>
References: <18038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18038#issuecomment-242960935
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will build a Docker image from a NixOS configuration:

https://github.com/puffnfresh/nix-files/blob/master/nixos-docker/default.nix

It should be more extensible, but it's currently working for what I need it to do. We should probably try and get this in nixpkgs, too.
