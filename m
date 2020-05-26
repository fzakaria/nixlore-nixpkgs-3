From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _3mux: 0.2.0 -> 1.0.1
Date: Tue, 26 May 2020 22:22:25 +0000
Message-ID: <86309.rc430740052@nixpkgs.nixlore.dev>
In-Reply-To: <86309.rc430739335@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev> <86309.rc430739335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309#discussion_r430740052
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/3mux/default.nix b/pkgs/tools/misc/3mux/default.nix
> @@ -21,4 +23,4 @@ buildGoModule rec {
>      # TODO: fix modules build on darwin
>      broken = stdenv.isDarwin;

@aaronjanse Thanks for letting me know.
