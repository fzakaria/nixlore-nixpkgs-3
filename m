From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Fri, 27 Dec 2019 21:48:17 +0000
Message-ID: <76180.rc361751159@nixpkgs.nixlore.dev>
In-Reply-To: <76180.patch.b6d1a7d209bd@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev> <76180.patch.b6d1a7d209bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#discussion_r361751159
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.xp-pen.com/download-46.html;
> +    description = "Driver for the XP-PEN G430 drawing tablet";
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    maintainers = [ Yvar192 ];

```suggestion
    maintainers = with maintainers; [ Yvar192 ];
```
Need to also add yourself to the maintainers list.
