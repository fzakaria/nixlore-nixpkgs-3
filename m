From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Port tests to python
Date: Mon, 11 Nov 2019 06:39:36 +0000
Message-ID: <73131.rc344574481@nixpkgs.nixlore.dev>
In-Reply-To: <73131@nixpkgs.nixlore.dev>
References: <73131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73131#discussion_r344574481
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/roundcube.nix b/nixos/tests/roundcube.nix
> @@ -21,7 +21,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>    };
>  
>    testScript = ''
> -    roundcube.start
> +    roundcube.start()

oh good catch... :+1:
