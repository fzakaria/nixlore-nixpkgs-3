From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefetch-npm-deps: transient network errors during response body reads bypass retries
Date: Sat, 02 Jan 2027 00:54:18 +0000
Message-ID: <608320.c8295151589@nixpkgs.nixlore.dev>
In-Reply-To: <608320@nixpkgs.nixlore.dev>
References: <608320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608320#issuecomment-8295151589
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @init0-lux prefetch-npm-deps is also referenced directly by [npmConfigHook](https://github.com/NixOS/nixpkgs/blob/6bc3eaf355ffea5b9cc15275820b44415411a339/pkgs/build-support/node/build-npm-package/hooks/default.nix#L29), so changing it does affect the output paths of packages built with buildNpmPackage.
