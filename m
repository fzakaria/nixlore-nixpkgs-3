From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perkeep: 20170505 -> 0.10.1
Date: Sat, 21 Jul 2018 16:58:27 +0000
Message-ID: <43840.rc204215676@nixpkgs.nixlore.dev>
In-Reply-To: <43840.rc204213608@nixpkgs.nixlore.dev>
References: <43840@nixpkgs.nixlore.dev> <43840.rc204213608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43840#discussion_r204215676
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/perkeep/default.nix b/pkgs/applications/misc/perkeep/default.nix
> @@ -1,72 +1,41 @@
> [...]
> -  gcimporter15 = fetchgit {
> -    url = "https://go.googlesource.com/tools";
> -    rev = "f8f2f88271bf2c23f28a09d288d26507a9503c97";
> -    sha256 = "1pchwizx1sdli59g8r0p4djfjkchcvh8msfpp3ibvz3xl250jh0n";
> -  };
> -
> -in
>  stdenv.mkDerivation rec {

Sure, let me give that a try, I'll ping you once I addressed your comment. Thx @Mic92 for the review!
