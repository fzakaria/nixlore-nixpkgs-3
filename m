From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby built
Date: Fri, 11 Aug 2017 17:27:10 +0000
Message-ID: <28083.rc132741270@nixpkgs.nixlore.dev>
In-Reply-To: <28083.rc132740875@nixpkgs.nixlore.dev>
References: <28083@nixpkgs.nixlore.dev> <28083.rc132740875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28083#discussion_r132741270
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -49,12 +49,12 @@ let
>            rev    = tag;
>            sha256 = sha256.git;
>          } else fetchurl {
> -          url = "http://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";

Method was introduced here: https://github.com/NixOS/nix/pull/721
This does not explain, why it happened to you in `16.09`.
