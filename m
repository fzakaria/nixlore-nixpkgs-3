From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Sun, 15 Sep 2019 15:57:30 +0000
Message-ID: <68820.rc324469751@nixpkgs.nixlore.dev>
In-Reply-To: <68820.rc324468969@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev> <68820.rc324468969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820#discussion_r324469751
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/package-lock.json b/pkgs/data/fonts/iosevka/package-lock.json
> @@ -1,62 +1,286 @@
>  {

It seems that they are using node2nix: https://github.com/svanderburg/node2nix
Exemple here: https://github.com/NixOS/nixpkgs/blob/40d59c6e8e1f179822f6f78a221a097aca3169d1/pkgs/tools/networking/airfield/deps.sh
Or here: https://github.com/NixOS/nixpkgs/blob/40d59c6e8e1f179822f6f78a221a097aca3169d1/pkgs/tools/security/bitwarden-cli/generate.sh

Should I make the migration too ?
