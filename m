From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pistol: init at 0.0.4
Date: Thu, 13 Feb 2020 16:42:50 +0000
Message-ID: <80015.rc378981860@nixpkgs.nixlore.dev>
In-Reply-To: <80015.patch.27670f8070d6@nixpkgs.nixlore.dev>
References: <80015@nixpkgs.nixlore.dev> <80015.patch.27670f8070d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80015#discussion_r378981860
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pistol/default.nix b/pkgs/tools/misc/pistol/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "General purpose file previewer designed for Ranger, Lf to make scope.sh redundant";
> +    homepage = "https://github.com/doronbehar/pistol";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ doronbehar ];
> +    platforms = platforms.all;

let the `buildGoModule` helper take care of this
```suggestion
```
