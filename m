From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xournal: Darwin support
Date: Sun, 25 Dec 2016 08:13:20 +0000
Message-ID: <21400.rc93825199@nixpkgs.nixlore.dev>
In-Reply-To: <21400.patch.346c1db2ac33@nixpkgs.nixlore.dev>
References: <21400@nixpkgs.nixlore.dev> <21400.patch.346c1db2ac33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21400#discussion_r93825199
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xournal/default.nix b/pkgs/applications/graphics/xournal/default.nix
> @@ -50,8 +54,8 @@ stdenv.mkDerivation rec {
>    meta = {

You can use `meta = with stdenv.lib; ...` to get the attributes like licenses into scope here.
