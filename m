From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Sat, 19 Oct 2019 17:32:21 +0000
Message-ID: <70535.rc336746443@nixpkgs.nixlore.dev>
In-Reply-To: <70535.rc333265682@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.rc333265682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r336746443
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -57,20 +68,22 @@ in
>        version = "5.2";

whoops, I did download 5.3, but because of the kerfluffle with the conflict between it and photonevaporation, I forgot to up the version number.  I'll force push a fix.
