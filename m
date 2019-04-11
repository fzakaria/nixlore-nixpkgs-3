From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome3.pomodoro: 0.13.4 -> 0.15.1
Date: Thu, 11 Apr 2019 10:52:17 +0000
Message-ID: <59298.rc274366075@nixpkgs.nixlore.dev>
In-Reply-To: <59298.patch.4a3debad14cb@nixpkgs.nixlore.dev>
References: <59298@nixpkgs.nixlore.dev> <59298.patch.4a3debad14cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59298#discussion_r274366075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/pomodoro/default.nix b/pkgs/desktops/gnome-3/misc/pomodoro/default.nix
> @@ -1,49 +1,73 @@
> [...]
> +    libpeas
> +    sqlite
>    ];
>  
>    meta = with stdenv.lib; {
> -    homepage = http://gnomepomodoro.org/;
> +    homepage = https://gnomepomodoro.org/;
>      description = "A time management utility for GNOME based on the pomodoro technique";

```suggestion
    description = "Time management utility for GNOME based on the pomodoro technique";
```
