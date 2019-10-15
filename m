From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Tue, 15 Oct 2019 15:38:25 +0000
Message-ID: <71105.rc335029623@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334820152@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334820152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r335029623
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pppd.nix b/nixos/tests/pppd.nix
> @@ -0,0 +1,62 @@
> +import ./make-test.nix (
> +  let
> +    chap-secrets = {
> +      text = ''"flynn" * "reindeerflotilla" *'';

You assume correctly :) It's Flynn's password from [Tron](https://en.wikipedia.org/wiki/Tron). It's a classic "I need a quick password for testing" :P
