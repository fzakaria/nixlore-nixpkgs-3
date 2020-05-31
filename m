From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka, iosevka-bin: 2.3.3 -> 3.2.2
Date: Sun, 31 May 2020 05:06:26 +0000
Message-ID: <88533.rc432910281@nixpkgs.nixlore.dev>
In-Reply-To: <88533.patch.f9a94f989d4b@nixpkgs.nixlore.dev>
References: <88533@nixpkgs.nixlore.dev> <88533.patch.f9a94f989d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88533#discussion_r432910281
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
> @@ -12,7 +12,7 @@ in fetchzip {
>      unzip -j $downloadedFile \*.ttc -d $out/share/fonts/iosevka
>    '';
>  
> -  sha256 = "1dfm1888rii5kfmkxp5hnx8ycji57cbs5gazpgkxg1mnmn7i35wl";
> +  sha256 = "1hpwf4nyjl8rxwjiwmva07c0mn0pqyydxnzsvrzavydjivfqykzk";

```
hash mismatch in fixed-output derivation '/nix/store/kzdqlrvvcvk15ddzg7jlgwyvwmp2qlpy-iosevka-bin-3.1.0':
  wanted: sha256:1hpwf4nyjl8rxwjiwmva07c0mn0pqyydxnzsvrzavydjivfqykzk
  got:    sha256:1mnf6yp0v1svkhjf598yhcbihhd150nxrddk14d84ardk0d6z3na
```
