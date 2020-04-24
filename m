From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Fri, 24 Apr 2020 17:06:11 +0000
Message-ID: <85930.rc414728993@nixpkgs.nixlore.dev>
In-Reply-To: <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r414728993
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "microsoft";
> +    repo = "python-language-server";
> +    rev = "c66e4043eabc91121d7c5b7ae80d48b234e6b57a";
> +    sha256 = "1b40phk5ya7rxkv3gzdlqwn3a41yydb98ibgnljhzban01cnw3zp";
> +  };
> +
> +  buildInputs = [Nuget
> +                 dotnet-sdk_3];

```suggestion
  buildInputs = [
    Nuget
    dotnet-sdk_3
  ];
```
Formatting
