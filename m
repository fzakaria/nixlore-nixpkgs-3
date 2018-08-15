From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20180710 -> 20180815
Date: Wed, 15 Aug 2018 22:31:55 +0000
Message-ID: <45067.rc210430211@nixpkgs.nixlore.dev>
In-Reply-To: <45067.rc210310551@nixpkgs.nixlore.dev>
References: <45067@nixpkgs.nixlore.dev> <45067.rc210310551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45067#discussion_r210430211
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eclib/default.nix b/pkgs/development/libraries/eclib/default.nix
> @@ -27,14 +27,6 @@ stdenv.mkDerivation rec {
>      rev = "v${version}";
>      sha256 = "1kmwpw971sipb4499c9b35q5pz6sms5qndqrvq7396d8hhwjg1i2";

Wow, good thing I did a PR instead of directly pushing. We really should somehow incorporate the arguments in the hash so that just changing the version fails somehow. Thanks for catching that!
