From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: various
Date: Sat, 23 May 2020 07:27:40 +0000
Message-ID: <88431.rc429522944@nixpkgs.nixlore.dev>
In-Reply-To: <88431.patch.54f4bb44427d@nixpkgs.nixlore.dev>
References: <88431@nixpkgs.nixlore.dev> <88431.patch.54f4bb44427d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88431#discussion_r429522944
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -1,36 +1,59 @@
> [...]
> +trim_trailing_whitespace = unset
> +
> +# Disable for auto-generated node-packages files
> +[pkgs/development/node-packages/node-packages-v*.nix]
> +insert_final_newline = unset
> +
> +# Disable for auto-generated perl-packages file
> +[pkgs/top-level/perl-packages.nix]

Some of the stuff might be automatic. Some of it is manual. But there might be a lot of errors still though given its size.
