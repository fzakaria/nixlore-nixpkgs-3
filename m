From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocqPackages.vsrocq-language-server: 2.4.3 -> 2.5.1
Date: Tue, 15 Dec 2026 08:21:09 +0000
Message-ID: <599824.rc4926233978@nixpkgs.nixlore.dev>
In-Reply-To: <599824.patch.6a442162dc17@nixpkgs.nixlore.dev>
References: <599824@nixpkgs.nixlore.dev> <599824.patch.6a442162dc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599824#discussion_r4926233978
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4092,7 +4092,7 @@ let
>            publisher = "rocq-prover";
>            name = "vsrocq";
>            # When updating the version here, also update the language server vsrocq-language-server
> -          version = "2.5.0";
> +          version = "2.5.0"; # nixpkgs-update: no auto update

@Zimmi48 it looks like I did a mistake, right?
