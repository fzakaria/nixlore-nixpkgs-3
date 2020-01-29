From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: init at 0.18.2
Date: Wed, 29 Jan 2020 16:10:30 +0000
Message-ID: <78451.rc372478748@nixpkgs.nixlore.dev>
In-Reply-To: <78451.patch.5458f54a8301@nixpkgs.nixlore.dev>
References: <78451@nixpkgs.nixlore.dev> <78451.patch.5458f54a8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78451#discussion_r372478748
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -0,0 +1,33 @@
> +{ buildGoModule, go, lib, fetchFromGitHub, makeWrapper, ... }:
> +
> +buildGoModule rec {
> +  name = "operator-sdk";

```suggestion
  pname = "operator-sdk";
```
