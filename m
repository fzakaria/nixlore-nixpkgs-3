From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SkypeExport: init at 1.4.0
Date: Fri, 15 Dec 2017 13:26:23 +0000
Message-ID: <32694.c352005196@nixpkgs.nixlore.dev>
In-Reply-To: <32694@nixpkgs.nixlore.dev>
References: <32694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32694#issuecomment-352005196
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej But "skypeexport" would clash with the [directory name](https://nixos.org/nixpkgs/manual/#sec-organisation):

> Names of files and directories should be in lowercase, with dashes between words — not in camel case. For instance, it should be `all-packages.nix`, not `allPackages.nix` or `AllPackages.nix`.

I've taken this to apply also to the package names and have attempted to clarify the naming in https://github.com/NixOS/nixpkgs/pull/31668.
