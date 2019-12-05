From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/timezone: port to python
Date: Thu, 05 Dec 2019 19:04:03 +0000
Message-ID: <74858.rc354493020@nixpkgs.nixlore.dev>
In-Reply-To: <74858.rc353489673@nixpkgs.nixlore.dev>
References: <74858@nixpkgs.nixlore.dev> <74858.rc353489673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74858#discussion_r354493020
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -266,6 +266,7 @@ in
>    taskserver = handleTest ./taskserver.nix {};
>    telegraf = handleTest ./telegraf.nix {};
>    tiddlywiki = handleTest ./tiddlywiki.nix {};
> +  timezone = handleTest ./timezone.nix {};

@flokli try with the latest commit.
