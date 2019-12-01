From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 9.0.2 -> 9.1.0
Date: Sun, 01 Dec 2019 20:37:46 +0000
Message-ID: <74614.c560156132@nixpkgs.nixlore.dev>
In-Reply-To: <74614@nixpkgs.nixlore.dev>
References: <74614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74614#issuecomment-560156132
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine in nix-review. The binary looks ok but I didn't test it.
```
warning: unknown setting 'experimental-features'
[10 built, 91 copied (1336.4 MiB), 423.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/74614
7 package were built:
cups-filters ocrmypdf python37Packages.pikepdf python38Packages.pikepdf qpdf splix system-config-printer
```
btw seems like we could provide completions for the program (in another PR )
```
--completion-bash       output a bash complete command you can eval
--completion-zsh        output a zsh complete command you can eval
```
