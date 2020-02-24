From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.slackclient: 1.2.1 -> 2.5.0
Date: Mon, 24 Feb 2020 19:15:46 +0000
Message-ID: <80755.rc383460665@nixpkgs.nixlore.dev>
In-Reply-To: <80755.rc382886911@nixpkgs.nixlore.dev>
References: <80755@nixpkgs.nixlore.dev> <80755.rc382886911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80755#discussion_r383460665
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
> @@ -1,29 +1,55 @@
> [...]
> +    pytestcov
> +    pytestrunner
> +    responses
> +  ];
>  
>    meta = with stdenv.lib; {
>      description = "A client for Slack, which supports the Slack Web API and Real Time Messaging (RTM) API";
>      homepage = https://github.com/slackapi/python-slackclient;

done.
