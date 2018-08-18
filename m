From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Sat, 18 Aug 2018 10:17:22 +0000
Message-ID: <44601.c414047679@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-414047679
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice bloating up the module system should not be an issue. What would be an issue is users not being to figure out that NixOS support the feature they want because of the lack of documentation. For example that you can easily create mediawiki instances: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix

> the module system has massive problems, including being "non modular" to begin with; good luck starting two instances of Postgres, for instance.

Do not blame the module system for not being modular by the fact that NixOS does not have the features you are looking for. I bet one can write a `modular-postgres.nix` module and use it in NixOS.
