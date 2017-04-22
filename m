From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error in texlive-combined-2016
Date: Sat, 22 Apr 2017 10:07:59 +0000
Message-ID: <25061.c296362780@nixpkgs.nixlore.dev>
In-Reply-To: <25061@nixpkgs.nixlore.dev>
References: <25061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25061#issuecomment-296362780
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here [1] I cannot reproduce this.

[1]:
```
# nixos-version
17.03.1024.2af7c40ed9 (Gorilla)
# nix-env --version
nix-env (Nix) 1.11.8
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1024.2af7c40ed9"
```
