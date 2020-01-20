From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleprompter: init at 2.3.4
Date: Mon, 20 Jan 2020 20:16:31 +0000
Message-ID: <78130.rc368712186@nixpkgs.nixlore.dev>
In-Reply-To: <78130.r345515901@nixpkgs.nixlore.dev>
References: <78130@nixpkgs.nixlore.dev> <78130.r345515901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78130#discussion_r368712186
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/telepromter/default.nix b/pkgs/applications/misc/telepromter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +     type = "Application";
> +     desktopName = "Telepromter";
> +  };
> +
> +  meta = {
> +    description = "The most complete, free, teleprompter app on the web";
> +    license = with lib.licenses; [ gpl3 ];
> +    homepage = "https://www.precice.org://github.com/ImaginarySense/Teleprompter-Core";

What?
