From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse: add Eclipse IDE for Java Developers 4.7 and 4.8
Date: Sun, 14 Oct 2018 21:31:14 +0000
Message-ID: <48395.rc225009855@nixpkgs.nixlore.dev>
In-Reply-To: <48395.patch.d767a345d81e@nixpkgs.nixlore.dev>
References: <48395@nixpkgs.nixlore.dev> <48395.patch.d767a345d81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48395#discussion_r225009855
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -227,6 +227,42 @@ rec {
>      };
>    };
>    eclipse_sdk_37 = eclipse-sdk-37; # backward compatibility, added 2016-01-30
> +  
> +  ### Eclipse Java
> +  
> +  eclipse-java-47 = buildEclipse {

Since this is a new package and there is no concern about accommodating people preferring to stay on an older version I think we can remove the 4.7 version here.
