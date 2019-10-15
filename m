From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Tue, 15 Oct 2019 08:39:16 +0000
Message-ID: <71105.rc334820152@nixpkgs.nixlore.dev>
In-Reply-To: <71105.patch.ae02b3dd1f45@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.patch.ae02b3dd1f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334820152
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pppd.nix b/nixos/tests/pppd.nix
> @@ -0,0 +1,62 @@
> +import ./make-test.nix (
> +  let
> +    chap-secrets = {
> +      text = ''"flynn" * "reindeerflotilla" *'';

I assume this is not a real password :-)
