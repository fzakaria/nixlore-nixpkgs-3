From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sun, 09 Dec 2018 20:36:34 +0000
Message-ID: <51109.rc240052116@nixpkgs.nixlore.dev>
In-Reply-To: <51109.patch.cbbd839bc4c6@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev> <51109.patch.cbbd839bc4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#discussion_r240052116
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,4 +1,13 @@
> +let
> +  looks-like-nixos-lib = { path, prefix }:

`camelCase` please.
