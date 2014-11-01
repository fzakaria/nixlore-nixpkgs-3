From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfree in configuration.nix doesn't enable instantiating unfree packages
Date: Sat, 01 Nov 2014 16:25:29 +0000
Message-ID: <4766.c61373596@nixpkgs.nixlore.dev>
In-Reply-To: <4766@nixpkgs.nixlore.dev>
References: <4766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4766#issuecomment-61373596
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system configuration file affects only `nixos-rebuild`. You should set `allowUnfree` in `~/.nixpkgs/config.nix`. Note that the error message actually tells you that.
