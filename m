From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: update gssapi patch, fix the build
Date: Thu, 15 Sep 2016 20:15:41 +0000
Message-ID: <18621.rc79051679@nixpkgs.nixlore.dev>
In-Reply-To: <18621.rc78900785@nixpkgs.nixlore.dev>
References: <18621@nixpkgs.nixlore.dev> <18621.rc78900785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18621#discussion_r79051679
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -17,9 +17,10 @@ let
>      sha256 = "682b4a6880d224ee0b7447241b684330b731018585f1ba519f46660c10d63950";
>    };
>  
> +  # **please** update this patch when you update to a new openssh release.

unfortunately the only way I know of is to find a newer version in the Debian source repo ... which may not be available right away when there is an openssh release :-/
