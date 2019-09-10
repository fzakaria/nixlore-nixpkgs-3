From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikutter: 3.5.13 -> 3.8.7
Date: Tue, 10 Sep 2019 13:47:03 +0000
Message-ID: <60808.rc322752171@nixpkgs.nixlore.dev>
In-Reply-To: <60808.rc322731111@nixpkgs.nixlore.dev>
References: <60808@nixpkgs.nixlore.dev> <60808.rc322731111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60808#discussion_r322752171
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -54,7 +69,6 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    broken = true;

The build itself is not broken, and there are no tests for this... For any bugs during usage we can open new issues but it seems like this has no users yet.
