From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Sun, 26 Apr 2020 18:12:29 +0000
Message-ID: <85933.c619598341@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-619598341
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the suggestion by @arianvp I've gone ahead and change the purpose of this PR.
Until https://github.com/NixOS/nixpkgs/issues/77925 is resolved we cannot merge the change of default runtime from `docker` to `podman`.

It's still my intent to do so but for now we're mainly changing the module name and making the backend configurable.
