From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] junicode: update to 1.002 and correct license
Date: Sat, 04 Apr 2020 13:29:49 +0000
Message-ID: <82044.rc403470331@nixpkgs.nixlore.dev>
In-Reply-To: <82044.patch.9c7dc00719c9@nixpkgs.nixlore.dev>
References: <82044@nixpkgs.nixlore.dev> <82044.patch.9c7dc00719c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82044#discussion_r403470331
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
> @@ -1,20 +1,21 @@
> [...]
> -  sha256 = "0q4si9pnbif36154sv49kzc7ygivgflv81nzmblpz3b2p77g9956";
> +  sha256 = "1n170gw41lr0zr5958z5cgpg6i1aa7kj7iq9s6gdh1cqq7hhgd08";
>  
>    meta = {
>      homepage = http://junicode.sourceforge.net/;
>      description = "A Unicode font for medievalists";
> -    license = lib.licenses.gpl2Plus;
> +    maintainers = [ lib.maintainers.ivan-timokhin ];

```suggestion
    maintainers = with lib.maintainers; [ ivan-timokhin ];
```
