From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Wed, 29 Jul 2020 12:06:55 +0000
Message-ID: <88110.rc462248170@nixpkgs.nixlore.dev>
In-Reply-To: <88110.rc461268969@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.rc461268969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r462248170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -119,22 +164,17 @@ let
>            echo -e "\nGenerating rplugin.vim failed!"

:+1:. Please tell me if that works now.
