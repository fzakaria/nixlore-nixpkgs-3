From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Thu, 03 Dec 2026 15:20:05 +0000
Message-ID: <555734.rc4786907462@nixpkgs.nixlore.dev>
In-Reply-To: <555734.rc4777995731@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev> <555734.rc4777995731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#discussion_r4786907462
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203152005.vExiatYGM8JCJdfZf5DE3XhgUluEKRIkRcecjiDbBgw@z>

> diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
> @@ -337,18 +337,41 @@ let
>      };
>    };
>  
> +  tests-strictDeps = {
> +    testStrictDepsExplicitlyFalse = {

Changed the test names with the latest force push.
