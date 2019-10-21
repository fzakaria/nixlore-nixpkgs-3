From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elm 0.19.1
Date: Mon, 21 Oct 2019 17:58:21 +0000
Message-ID: <71538.rc337157617@nixpkgs.nixlore.dev>
In-Reply-To: <71538.patch.5235b190459f@nixpkgs.nixlore.dev>
References: <71538@nixpkgs.nixlore.dev> <71538.patch.5235b190459f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71538#discussion_r337157617
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -66,6 +66,7 @@ self: super: {
>    th-expand-syns = doJailbreak super.th-expand-syns;
>    # TODO: remove when upstream accepts https://github.com/snapframework/io-streams-haproxy/pull/17
>    io-streams-haproxy = doJailbreak super.io-streams-haproxy; # base >=4.5 && <4.13
> +  snap-server = doJailbreak super.snap-server;

@BrianHicks this is the solution for snap issue we've talked about.
