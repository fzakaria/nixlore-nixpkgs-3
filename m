From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.7.3 -> 6.0, add Qt wrapping
Date: Sun, 23 Feb 2020 18:30:13 +0000
Message-ID: <70831.rc383027426@nixpkgs.nixlore.dev>
In-Reply-To: <70831.patch.ace4b7f76202@nixpkgs.nixlore.dev>
References: <70831@nixpkgs.nixlore.dev> <70831.patch.ace4b7f76202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70831#discussion_r383027426
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
> @@ -1,19 +1,20 @@
> [...]
>      repo = "leo-editor";
> -    rev = version;
> -    sha256 = "0ri6l6cxwva450l05af5vs1lsgrz6ciwd02njdgphs9pm1vwxbl9";
> +    rev = "v${version}";
> +    sha256 = "16hfhqxzkkzrv7mza24dypvm4zcarir6kw6fxvib2icrd12jyr6m";
>    };
>  
>    dontBuild = true;

How come?
