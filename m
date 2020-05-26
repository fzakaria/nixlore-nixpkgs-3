From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _3mux: 0.2.0 -> 1.0.1
Date: Tue, 26 May 2020 22:20:27 +0000
Message-ID: <86309.rc430739335@nixpkgs.nixlore.dev>
In-Reply-To: <86309.patch.f0a932979b08@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev> <86309.patch.f0a932979b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309#discussion_r430739335
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/3mux/default.nix b/pkgs/tools/misc/3mux/default.nix
> @@ -21,4 +23,4 @@ buildGoModule rec {
>      # TODO: fix modules build on darwin
>      broken = stdenv.isDarwin;

For some reason, `3mux` builds on darwin but cross-compiling to darwin from linux doesn't work. I think this is `3mux`'s fault somehow
