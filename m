From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elvish: a small fixup
Date: Fri, 25 Jan 2019 00:29:24 +0000
Message-ID: <54531.rc250829252@nixpkgs.nixlore.dev>
In-Reply-To: <54531.patch.dfca0ef4e8d1@nixpkgs.nixlore.dev>
References: <54531@nixpkgs.nixlore.dev> <54531.patch.dfca0ef4e8d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54531#discussion_r250829252
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
> @@ -12,17 +12,22 @@ buildGoPackage rec {
>    '';
>  
>    src = fetchFromGitHub {
> -    repo = "elvish";
>      owner = "elves";
> -    rev = version;
> +    repo = "elvish";

```suggestion
    repo = pname;
```
