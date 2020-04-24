From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 24 Apr 2020 12:46:28 +0000
Message-ID: <85933.c618987157@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-618987157
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this should be renamed docker-containers -> podman-containers since this is not really docker containers anymore? And maybe put it under virtualisation namespace if we are at it.

I would rather not switch the name to `podman-containers` as I consider the runtime implementation to be unimportant.
I think `docker-containers` is a fine name even if we're not using `docker` as the underlying implementation any longer.
