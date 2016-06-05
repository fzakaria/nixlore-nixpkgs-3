From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: System configuration
Date: Sun, 05 Jun 2016 20:07:42 +0000
Message-ID: <16000.c223834514@nixpkgs.nixlore.dev>
In-Reply-To: <16000@nixpkgs.nixlore.dev>
References: <16000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16000#issuecomment-223834514
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To checkout a mercurial repository you can use `fetchhg`. Nix and nixos aren't meant to manage your home directory. What kind of ACL permissions do you want to set? Because everything is in /nix/store I don't know if there are too many permissions you have to manage. Home directories belong to the user and everything else is managed by nix. Nix expressions aren't meant to replace shell script or build tools, but are only meant to describe packages and configuration.
