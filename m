From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.8.4 -> 4.8.5
Date: Wed, 05 Jun 2019 16:20:00 +0000
Message-ID: <62703.rc290824152@nixpkgs.nixlore.dev>
In-Reply-To: <62703.patch.453c9a5ec777@nixpkgs.nixlore.dev>
References: <62703@nixpkgs.nixlore.dev> <62703.patch.453c9a5ec777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62703#discussion_r290824152
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -2,19 +2,15 @@
>  
>  stdenv.mkDerivation rec {
>    name = "z3-${version}";

change to pname while changing stuff? (can also change to `repo = pname`)
