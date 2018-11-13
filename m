From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09 incompatible with 18.03 ddclient configuration
Date: Tue, 13 Nov 2018 19:09:07 +0000
Message-ID: <49258.c438398006@nixpkgs.nixlore.dev>
In-Reply-To: <49258@nixpkgs.nixlore.dev>
References: <49258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49258#issuecomment-438398006
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be reopened, because of a failure to build:

> The option value `services.ddclient.domains' in `/home/coretemp/src/nixpkgs-channels/nixos/modules/rename.nix' is not of type `list of strings'.
