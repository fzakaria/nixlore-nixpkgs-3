From: "justinwoo" <justinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:46:13 +0000
Message-ID: <57927.rc267344497@nixpkgs.nixlore.dev>
In-Reply-To: <57927.rc267338730@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev> <57927.rc267338730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#discussion_r267344497
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -0,0 +1,53 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +
> +# from justinwoo/easy-purescript-nix

I plan to maintain my own repo but upstream these changes regularly, so should I just keep this here?
