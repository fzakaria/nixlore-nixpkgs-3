From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: use the default requests package
Date: Fri, 01 Jun 2018 16:59:01 +0000
Message-ID: <41362.rc192456286@nixpkgs.nixlore.dev>
In-Reply-To: <41362.rc192448323@nixpkgs.nixlore.dev>
References: <41362@nixpkgs.nixlore.dev> <41362.rc192448323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41362#discussion_r192456286
X-GitHub-Login: cillianderoiste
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

Thanks @xeji, I now see that I made a mistake when testing it and the PR isn't actually valid so I'll close it.
