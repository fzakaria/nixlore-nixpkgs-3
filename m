From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo 1.10.1: fix missing dependency
Date: Mon, 04 May 2020 15:51:37 +0000
Message-ID: <80655.rc419538780@nixpkgs.nixlore.dev>
In-Reply-To: <80655.patch.a8a2337c15f1@nixpkgs.nixlore.dev>
References: <80655@nixpkgs.nixlore.dev> <80655.patch.a8a2337c15f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80655#discussion_r419538780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/package.json b/pkgs/development/interpreters/clojurescript/lumo/package.json
> @@ -1,40 +1,49 @@
> [...]
>      "death": "^1.1.0",
> -    "flow-bin": "0.85.0",
> +    "flow-bin": "0.118.0",
>      "google-closure-compiler-js": "20170910.0.1",
> +    "glob": "^7.1.3",
> +    "gunzip-maybe": "^1.4.1",
> +    "insert-module-globals": "^7.2.0",
>      "jszip": "github:anmonteiro/jszip#patch-1",

This repository is no longer reachable.
