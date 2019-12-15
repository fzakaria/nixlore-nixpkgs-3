From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-server: 2.3.1 -> 2.4.5
Date: Sun, 15 Dec 2019 02:47:39 +0000
Message-ID: <75644.rc357949851@nixpkgs.nixlore.dev>
In-Reply-To: <75644.patch.a58c032620be@nixpkgs.nixlore.dev>
References: <75644@nixpkgs.nixlore.dev> <75644.patch.a58c032620be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75644#discussion_r357949851
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gtk-server/default.nix b/pkgs/development/interpreters/gtk-server/default.nix
> @@ -1,28 +1,28 @@
> [...]
> +  meta = with stdenv.lib; {
>      description = "gtk-server for interpreted GUI programming";
>      homepage = http://www.gtk-server.org/;
> -    license = stdenv.lib.licenses.gpl2Plus;
> -    maintainers = [stdenv.lib.maintainers.tohl];
> -    platforms = stdenv.lib.platforms.linux;
> +    license = licenses.gpl2Plus;
> +    maintainers = [ maintainers.tohl];

```suggestion
    maintainers = [ maintainers.tohl ];
```
