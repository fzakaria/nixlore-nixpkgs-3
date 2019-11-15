From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 16:36:40 +0000
Message-ID: <73461.rc346909876@nixpkgs.nixlore.dev>
In-Reply-To: <73461.patch.3077042080c4@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.patch.3077042080c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346909876
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4630,6 +4630,8 @@ in
>  
>    latexrun = callPackage ../tools/typesetting/tex/latexrun { };
>  
> +  pplatex = callPackage ../tools/typesetting/tex/pplatex { };

Seems like this place is for packages starting with a letter "L"
