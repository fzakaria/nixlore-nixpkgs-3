From: "chshersh" <chshersh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages: unbreak typerep-map, co-log and co-log-sys
Date: Sat, 18 Apr 2020 20:25:21 +0000
Message-ID: <85486.rc410746186@nixpkgs.nixlore.dev>
In-Reply-To: <85486@nixpkgs.nixlore.dev>
References: <85486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85486#discussion_r410746186
X-GitHub-Login: chshersh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -3637,8 +3637,6 @@ broken-packages:
>    - cmt
>    - cmv
>    - cnc-spec-compiler
> -  - co-log

Btw, newer updated versions of `co-log-core` and `co-log` are released to Hackage:

* http://hackage.haskell.org/package/co-log-core-0.2.1.1
* http://hackage.haskell.org/package/co-log-0.4.0.1
