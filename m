From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Wed, 21 Aug 2019 23:55:49 +0000
Message-ID: <67222.rc316448686@nixpkgs.nixlore.dev>
In-Reply-To: <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev> <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#discussion_r316448686
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gthree/default.nix b/pkgs/development/libraries/gthree/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "gthree";
> +  version = "unstable-2019-08-21";
> +
> +  outputs = [ "out" "dev" "devdoc" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "alexlarsson";
> +    repo = "gthree";

```suggestion
    repo = pname;
```
