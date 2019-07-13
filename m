From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 15:48:36 +0000
Message-ID: <64705.rc303209762@nixpkgs.nixlore.dev>
In-Reply-To: <64705.patch.5d053d83339d@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.patch.5d053d83339d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303209762
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "protontricks";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Matoking";
> +    repo = "protontricks";

```suggestion
    repo = pname;
```
