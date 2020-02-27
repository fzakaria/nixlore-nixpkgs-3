From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: add googletrans and gtts python dependencies
Date: Thu, 27 Feb 2020 12:36:41 +0000
Message-ID: <81150.rc385099200@nixpkgs.nixlore.dev>
In-Reply-To: <81150.patch.8348af4466f9@nixpkgs.nixlore.dev>
References: <81150@nixpkgs.nixlore.dev> <81150.patch.8348af4466f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81150#discussion_r385099200
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
> @@ -17,6 +17,8 @@ python.pkgs.buildPythonApplication rec {
>    buildInputs = [ anki ];
>  
>    propagatedBuildInputs = with python.pkgs; [
> +    googletrans
> +    gtts

~you need to package [`gtts`](https://pypi.org/project/gTTS/)~ sorry, I saw the linked PR
