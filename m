From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 17:45:49 +0000
Message-ID: <73461.rc346937809@nixpkgs.nixlore.dev>
In-Reply-To: <73461.rc346909876@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.rc346909876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346937809
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4630,6 +4630,8 @@ in
>  
>    latexrun = callPackage ../tools/typesetting/tex/latexrun { };
>  
> +  pplatex = callPackage ../tools/typesetting/tex/pplatex { };

I've noticed that not everybody follows the ordering and hence deliberately placed it where I figured it may make more sense. Happy to change if you would like
