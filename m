From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Mon, 03 Jul 2017 07:14:48 +0000
Message-ID: <27024.rc125222140@nixpkgs.nixlore.dev>
In-Reply-To: <27024.rc125191514@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev> <27024.rc125191514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#discussion_r125222140
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/mailcatcher/default.nix b/pkgs/development/web/mailcatcher/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, bundlerEnv, ruby, makeWrapper }:

`lib` parameter removed :)
