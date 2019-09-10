From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.8.6 -> 1.3.1
Date: Tue, 10 Sep 2019 09:33:02 +0000
Message-ID: <68271.rc322643276@nixpkgs.nixlore.dev>
In-Reply-To: <68271.rc321977288@nixpkgs.nixlore.dev>
References: <68271@nixpkgs.nixlore.dev> <68271.rc321977288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68271#discussion_r322643276
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
> @@ -1,22 +1,17 @@
> [...]
> +  modSha256 = "09mg1lrq93jpl98yp51mpqziarl5dgwm3ifi7f16lchvyy192k3f";
>  
>    src = fetchFromGitHub {
>      owner = "drone";
>      repo = "drone";
> -    rev = revision;
> -    sha256 = "0miq2012nivvr1ysi3aa2xrr5ak3mf0l3drybyc83iycy0kp4bda";
> +    rev = "e1ed2623b15e1ab77a468f07cf28307423c0fc88";

Thanks for your feedback, I've switched to a tagged revision and updated the maintainers list.
