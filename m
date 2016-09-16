From: "ryansydnor" <ryansydnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0rc2 -> 0.9.0rc3
Date: Fri, 16 Sep 2016 15:05:59 +0000
Message-ID: <18647.rc79188481@nixpkgs.nixlore.dev>
In-Reply-To: <18647.patch.164036d728ee@nixpkgs.nixlore.dev>
References: <18647@nixpkgs.nixlore.dev> <18647.patch.164036d728ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18647#discussion_r79188481
X-GitHub-Login: ryansydnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -5,21 +5,17 @@
> [...]
> -      sha256 = "01wc9bmqq1rfayqnjm7rkjhbcj7h6ah4vv10s6hglnq9s4axvxp6";
> +      url = "mirror://pypi/b/${pname}/${name}.tar.gz";
> +      sha256 = "0a05dgc5nn6sx3nicfvqwar9iy8yxhq92688dhs5p6mzjxaprlxm";
>      };
>  
>      propagatedBuildInputs = with pythonPackages; [ setuptools ];
>  
> -    # doesn't seem to break without this...

exciting!
