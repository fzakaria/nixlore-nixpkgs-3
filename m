From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.slackclient: 1.2.1 -> 2.5.0
Date: Sat, 22 Feb 2020 05:00:56 +0000
Message-ID: <80755.rc382886816@nixpkgs.nixlore.dev>
In-Reply-To: <80755.patch.aa8cb23f1b37@nixpkgs.nixlore.dev>
References: <80755@nixpkgs.nixlore.dev> <80755.patch.aa8cb23f1b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80755#discussion_r382886816
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
> @@ -1,29 +1,55 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner  = "slackapi";
>      repo   = pname;
>      rev    = version;
> -    sha256 = "073fwf6fm2sqdp5ms3vm1v3ljh0pldi69k048404rp6iy3cfwkp0";
> +    sha256 = "1ngj1mivbln19546195k400w9yaw69g0w6is7c75rqwyxr8wgzsk";
>    };

Add `disabled=isPy27` to remove Python 2.7 support
