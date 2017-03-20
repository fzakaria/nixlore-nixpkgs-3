From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: R16 -> R17
Date: Mon, 20 Mar 2017 18:58:58 +0000
Message-ID: <24123.rc106987661@nixpkgs.nixlore.dev>
In-Reply-To: <24123.rc106920975@nixpkgs.nixlore.dev>
References: <24123@nixpkgs.nixlore.dev> <24123.rc106920975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24123#discussion_r106987661
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10531,7 +10531,7 @@ with pkgs;
>      spidermonkey = spidermonkey_1_8_5;
>      python = python27;
>      sphinx = python27Packages.sphinx;
> -    erlang = erlangR16;
> +    erlang = erlangR17;

`couchdb2` uses R18, not sure if they will update v1.
