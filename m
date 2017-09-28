From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpl: init at 1.5.6
Date: Thu, 28 Sep 2017 12:32:40 +0000
Message-ID: <29894.rc141603778@nixpkgs.nixlore.dev>
In-Reply-To: <29894.rc141584553@nixpkgs.nixlore.dev>
References: <29894@nixpkgs.nixlore.dev> <29894.rc141584553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29894#discussion_r141603778
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19269,6 +19269,8 @@ in {
>      };
>    };
>  
> +  rpl = callPackage ../tools/text/rpl {};

Yes. We need to build python programs only against a single python version. pythonPackages are build against all versions.
