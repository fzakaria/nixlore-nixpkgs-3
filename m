From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Sun, 06 Oct 2019 20:20:55 +0000
Message-ID: <70535.rc331808421@nixpkgs.nixlore.dev>
In-Reply-To: <70535.patch.683944b39764@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.patch.683944b39764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r331808421
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -27,6 +37,7 @@ let
>          homepage = "https://geant4.web.cern.ch/support/download";
>          license = licenses.g4sl;
>          platforms = platforms.all;
> +        inherit priority;

This I haven't seen before. What effect does different values have?
