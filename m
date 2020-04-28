From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Tue, 28 Apr 2020 02:52:25 +0000
Message-ID: <85930.rc416287975@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415475383@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415475383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r416287975
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +      unpackPhase = "true";
> +
> +      buildInputs = [Nuget];
> +
> +      buildPhase = ''
> +        mkdir home
> +        export HOME=$PWD/home

Already done
