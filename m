From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completion support in nix-shell
Date: Mon, 11 Jan 2021 18:48:54 +0000
Message-ID: <26031.c758149413@nixpkgs.nixlore.dev>
In-Reply-To: <26031@nixpkgs.nixlore.dev>
References: <26031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26031#issuecomment-758149413
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost done. I've added support for file based shells in https://github.com/NixOS/nixpkgs/pull/103501. Remember to use `nativeBuildInputs`.

Will write a Nix pr for the nix-shell command line.
