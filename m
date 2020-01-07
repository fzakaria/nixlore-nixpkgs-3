From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: Use wrapQtAppsHook
Date: Tue, 07 Jan 2020 02:16:50 +0000
Message-ID: <75405.rc363566609@nixpkgs.nixlore.dev>
In-Reply-To: <75405.rc363540146@nixpkgs.nixlore.dev>
References: <75405@nixpkgs.nixlore.dev> <75405.rc363540146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75405#discussion_r363566609
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
> @@ -45,14 +47,14 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [
>      pkgconfig
> -    gitAndTools.gitFull

Fixed.
