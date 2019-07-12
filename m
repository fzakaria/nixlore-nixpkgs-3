From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Fri, 12 Jul 2019 02:02:05 +0000
Message-ID: <64462.rc302803208@nixpkgs.nixlore.dev>
In-Reply-To: <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r302803208
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
> @@ -5,6 +5,7 @@
>  , pytest
>  , unittest2
>  , pkgs
> +, mock

```suggestion
, mock
, substituteAll
```

fixes eval
