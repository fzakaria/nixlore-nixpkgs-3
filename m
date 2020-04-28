From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Tue, 28 Apr 2020 05:29:03 +0000
Message-ID: <85930.rc416337099@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415472129@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415472129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r416337099
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    Nuget
> +    dotnet-sdk_3
> +    makeWrapper
> +  ];
> +
> +  buildPhase = ''
> +    mkdir home
> +    export HOME=$PWD/home

Aha, I got one of these but not the other -- done now
