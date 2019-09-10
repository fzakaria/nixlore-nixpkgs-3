From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikutter: 3.5.13 -> 3.8.7
Date: Tue, 10 Sep 2019 13:07:27 +0000
Message-ID: <60808.rc322731111@nixpkgs.nixlore.dev>
In-Reply-To: <60808.patch.dcfcf6c77adb@nixpkgs.nixlore.dev>
References: <60808@nixpkgs.nixlore.dev> <60808.patch.dcfcf6c77adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60808#discussion_r322731111
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -54,7 +69,6 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    broken = true;

Should not this still be marked as broken when you cannot log in?
