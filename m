From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Erlang/OTP 22
Date: Wed, 19 Jun 2019 19:01:11 +0000
Message-ID: <63296.rc295471482@nixpkgs.nixlore.dev>
In-Reply-To: <63296.patch.19c29796771f@nixpkgs.nixlore.dev>
References: <63296@nixpkgs.nixlore.dev> <63296.patch.19c29796771f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63296#discussion_r295471482
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R22.nix b/pkgs/development/interpreters/erlang/R22.nix
> @@ -0,0 +1,6 @@
> +{ mkDerivation }:
> +
> +mkDerivation rec {
> +  version = "22.0.3";
> +  sha256 = "1z5f92m8lks6j48fbfb4mp7wzprr9bv842xqp54az2xb8g2dcfnh";

darwin builds needs the same workaround for the sw_vers impurity as R21.
