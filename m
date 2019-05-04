From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasttext: init at 0.2.0
Date: Sat, 04 May 2019 18:46:27 +0000
Message-ID: <60781.rc280991737@nixpkgs.nixlore.dev>
In-Reply-To: <60781.patch.f029f8c5adbf@nixpkgs.nixlore.dev>
References: <60781@nixpkgs.nixlore.dev> <60781.patch.f029f8c5adbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60781#discussion_r280991737
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14051,6 +14051,8 @@ in
>  
>    lwan = callPackage ../servers/http/lwan { };
>  
> +  fasttext = callPackage ../applications/science/machine-learning/fasttext { };

It should rather be in the `### APPLICATIONS` section, right after `exrtools`
(and yes `labelImg` is also misplaced...)
