From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add vscodeWithConfiguration, vscodeExts2nix, vscodeEnv
Date: Mon, 30 Dec 2019 00:31:09 +0000
Message-ID: <76624.rc361881347@nixpkgs.nixlore.dev>
In-Reply-To: <76624.rc361863681@nixpkgs.nixlore.dev>
References: <76624@nixpkgs.nixlore.dev> <76624.rc361863681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76624#discussion_r361881347
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscodeEnv.nix b/pkgs/misc/vscode-extensions/vscodeEnv.nix
> @@ -0,0 +1,40 @@
> +#use vscodeWithConfiguration and vscodeExts2nix to create vscode exetuable that when exits(vscode) will update the mutable extension file, which is imported when getting evaluated by nix.
> +{ pkgs                            ? import <nixpkgs> {}

@eadwu sorry this was the wrong branch look at PR https://github.com/NixOS/nixpkgs/pull/76427 nixpkgs was removed there.
