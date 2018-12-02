From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Sun, 02 Dec 2018 21:14:52 +0000
Message-ID: <49915.rc238114924@nixpkgs.nixlore.dev>
In-Reply-To: <49915.patch.3e1acb0b44fb@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev> <49915.patch.3e1acb0b44fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#discussion_r238114924
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3349,6 +3349,8 @@ with pkgs;
>  
>    hylafaxplus = callPackage ../servers/hylafaxplus { };
>  
> +  hyperscan = callPackage ../development/libraries/hyperscan { };

This would be better located between `hyena` and `icu58` in the `### DEVELOPMENT / LIBRARIES` section.
(nitpick)
