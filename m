From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.slackclient: 1.2.1 -> 2.5.0
Date: Sat, 22 Feb 2020 05:00:39 +0000
Message-ID: <80755.rc382886787@nixpkgs.nixlore.dev>
In-Reply-To: <80755.patch.aa8cb23f1b37@nixpkgs.nixlore.dev>
References: <80755@nixpkgs.nixlore.dev> <80755.patch.aa8cb23f1b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80755#discussion_r382886787
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
> @@ -1,29 +1,55 @@
> [...]
> +, pytest-mock
> +, pytestCheckHook
> +, pytestcov
> +, pytestrunner
> +, requests
> +, responses
> +, six
> +, websocket_client

Add `isPy27` to disable Python 2.7
