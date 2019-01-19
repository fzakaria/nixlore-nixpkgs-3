From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Help needed] energyplus: init at 9.0.1
Date: Sat, 19 Jan 2019 11:27:54 +0000
Message-ID: <54307.rc249242495@nixpkgs.nixlore.dev>
In-Reply-To: <54307.patch.68dbfc2b51b6@nixpkgs.nixlore.dev>
References: <54307@nixpkgs.nixlore.dev> <54307.patch.68dbfc2b51b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54307#discussion_r249242495
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/energyplus/default.nix b/pkgs/applications/science/misc/energyplus/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, cmake, python }:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "energyplus";

```suggestion
  pname = "energyplus";
```
