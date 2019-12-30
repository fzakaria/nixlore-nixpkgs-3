From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bemenu: 0.1.0 -> 0.3.0
Date: Mon, 30 Dec 2019 15:40:32 +0000
Message-ID: <76676.rc362019097@nixpkgs.nixlore.dev>
In-Reply-To: <76676.patch.b20fbeee2a57@nixpkgs.nixlore.dev>
References: <76676@nixpkgs.nixlore.dev> <76676.patch.b20fbeee2a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76676#discussion_r362019097
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -9,19 +9,25 @@ assert ncursesSupport -> ncurses != null;
> [...]
> +stdenv.mkDerivation rec {
>    pname = "bemenu";
> -  version = "0.1.0";
> +  version = "0.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "Cloudef";
>      repo = "bemenu";

```suggestion
    repo = pname;
```
