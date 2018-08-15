From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Wed, 15 Aug 2018 10:55:39 +0000
Message-ID: <45056.rc210234000@nixpkgs.nixlore.dev>
In-Reply-To: <45056.rc210233748@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev> <45056.rc210233748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#discussion_r210234000
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/20kly/default.nix b/pkgs/games/20kly/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchurl, python2Packages }:

Another one of my style preferences: I'd format the argument list like this:

```
{ stdenv
, fetchurl
, python2Packages
}:
```

Because of the same reasons as the list formatting in #45057.
