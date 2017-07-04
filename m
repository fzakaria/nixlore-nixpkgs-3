From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Tue, 04 Jul 2017 06:15:36 +0000
Message-ID: <27094.rc125395765@nixpkgs.nixlore.dev>
In-Reply-To: <27094.patch.f6a7b851d4f6@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.patch.f6a7b851d4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r125395765
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -1,85 +1,82 @@
> [...]
>      };
>  
> -    propagatedBuildInputs = with pythonPackages; [ buildbot-pkg ];
> -
>      meta = with stdenv.lib; {
>        homepage = http://buildbot.net/;
> -      description = "Buildbot Console View Plugin";
> +      description = "Buildbot Waterfall View Plugin";

Can we get a long description too, since https://pypi.python.org/pypi/buildbot-waterfall-view also doesn't bother to give one?
