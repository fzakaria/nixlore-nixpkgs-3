From: "joakim1999" <joakim1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse: add Eclipse IDE for Java Developers 4.7 and 4.8
Date: Mon, 15 Oct 2018 14:57:06 +0000
Message-ID: <48395.rc225198054@nixpkgs.nixlore.dev>
In-Reply-To: <48395.rc225009855@nixpkgs.nixlore.dev>
References: <48395@nixpkgs.nixlore.dev> <48395.rc225009855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48395#discussion_r225198054
X-GitHub-Login: joakim1999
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

Ok
