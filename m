From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: R16 -> R17
Date: Mon, 20 Mar 2017 14:53:12 +0000
Message-ID: <24123.rc106921274@nixpkgs.nixlore.dev>
In-Reply-To: <24123.rc106920975@nixpkgs.nixlore.dev>
References: <24123@nixpkgs.nixlore.dev> <24123.rc106920975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24123#discussion_r106921274
X-GitHub-Login: mdaiter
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

Can't build against R18. The internal build script throws an error if it detects an Erlang version higher than 17.
