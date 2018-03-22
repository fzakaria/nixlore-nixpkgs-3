From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declaratively running a docker image
Date: Thu, 22 Mar 2018 08:14:29 +0000
Message-ID: <37553.c375213111@nixpkgs.nixlore.dev>
In-Reply-To: <37553@nixpkgs.nixlore.dev>
References: <37553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37553#issuecomment-375213111
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can use `config.docker-containers` to specify containers to run
https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/service-managers/docker.nix
