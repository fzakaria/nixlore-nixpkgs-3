From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pantable: init at 0.12.2
Date: Mon, 25 Feb 2019 21:26:10 +0000
Message-ID: <55797.rc260025058@nixpkgs.nixlore.dev>
In-Reply-To: <55797.rc257184969@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev> <55797.rc257184969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797#discussion_r260025058
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3191,6 +3193,10 @@ in {
>  
>    neuronpy = callPackage ../development/python-modules/neuronpy { };
>  
> +  panflute = callPackage ../tools/text/panflute { };

@FRidh: apologies, moved it to all-packages. As a separate commit I swapped an out-of-order entry, don't know if that is desirable otherwise I can revert.
