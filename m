From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.8.6 -> 1.3.1
Date: Sat, 07 Sep 2019 20:56:55 +0000
Message-ID: <68271.rc321983189@nixpkgs.nixlore.dev>
In-Reply-To: <68271.rc321977288@nixpkgs.nixlore.dev>
References: <68271@nixpkgs.nixlore.dev> <68271.rc321977288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68271#discussion_r321983189
X-GitHub-Login: avnik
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

I agree about using tagged revision, if it possible here.

Also if one of you want to overtake maintainership of drone, you are welcomed. I not use it actively at the moment.
