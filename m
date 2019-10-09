From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Wed, 09 Oct 2019 23:37:43 +0000
Message-ID: <70535.rc333277354@nixpkgs.nixlore.dev>
In-Reply-To: <70535.rc333266446@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev> <70535.rc333266446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#discussion_r333277354
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -1,22 +1,32 @@
>  { stdenv, fetchurl, }:

Strangely enough I could not find the corresponding environment variable we would have to set for it. Perhaps we can skip this data for now.
