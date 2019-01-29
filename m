From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 22:20:30 +0000
Message-ID: <54813.rc252042337@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.72857e28506f@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.72857e28506f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r252042337
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ruamel_yaml
> +  ];
> +
> +  meta = with lib; {
> +    homepage = https://f-droid.org;
> +    description = "Server and tools for F-Droid, the Free Software repository system for Android";
> +    license = licenses.agpl3;
> +  };

Would you like to maintain this package?
