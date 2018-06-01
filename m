From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: use the default requests package
Date: Fri, 01 Jun 2018 16:27:18 +0000
Message-ID: <41362.rc192448323@nixpkgs.nixlore.dev>
In-Reply-To: <41362.patch.8df34ab1cd9d@nixpkgs.nixlore.dev>
References: <41362@nixpkgs.nixlore.dev> <41362.patch.8df34ab1cd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41362#discussion_r192448323
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,19 +1,5 @@
> [...]
> -          sha256 = "0lyi82a0ijs1m7k9w1mqwbmq1qjsac35fazx7xqyh8ws76xanx52";
> -        };
> -      });
> -    };
> -  }).pkgs;
> -in
> +
>  python2Packages.buildPythonApplication rec {

 `python2.pkgs.buildPythonApplication` to fix eval
