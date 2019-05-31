From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen: 2.5.0 -> 2.5.8-beta
Date: Fri, 31 May 2019 09:30:05 +0000
Message-ID: <62144.rc289319769@nixpkgs.nixlore.dev>
In-Reply-To: <62144.rc289059990@nixpkgs.nixlore.dev>
References: <62144@nixpkgs.nixlore.dev> <62144.rc289059990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62144#discussion_r289319769
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen/default.nix b/pkgs/applications/video/vokoscreen/default.nix
> @@ -1,21 +1,26 @@
> [...]
> +
> +  pname = "vokoscreen";
> +  version = "2.5.8-beta";
> +
> +  src = fetchFromGitHub {
> +    owner   = "vkohaupt";
> +    repo    = "vokoscreen";
> +    rev     = "2bf2469803f76a0de4abdd19f3abc3229b259b7e";

since the tag is identical to the package version, I use the version variable directly now
