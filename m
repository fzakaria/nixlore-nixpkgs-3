From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker deamon not restarted after upgrade
Date: Sun, 16 Oct 2016 21:35:42 +0000
Message-ID: <19478.c254076767@nixpkgs.nixlore.dev>
In-Reply-To: <19478@nixpkgs.nixlore.dev>
References: <19478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19478#issuecomment-254076767
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like not restarting is intended: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/docker.nix#L120

This could be reconsidered, because newer docker version can support restarting `dockerd` without restarting containers.
