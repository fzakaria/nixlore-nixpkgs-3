From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Mon, 29 Jul 2019 07:45:10 +0000
Message-ID: <62708.rc308092778@nixpkgs.nixlore.dev>
In-Reply-To: <62708.patch.803108a1a6b3@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.patch.803108a1a6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r308092778
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  '';
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    gnome2.gtk

```suggestion
    gtk2
```
