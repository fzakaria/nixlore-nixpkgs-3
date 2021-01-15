From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable OCR for ccextractor
Date: Fri, 15 Jan 2021 00:18:51 +0000
Message-ID: <76534.rc557782983@nixpkgs.nixlore.dev>
In-Reply-To: <76534.patch.65256c699b4e@nixpkgs.nixlore.dev>
References: <76534@nixpkgs.nixlore.dev> <76534.patch.65256c699b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76534#discussion_r557782983
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ccextractor/default.nix b/pkgs/applications/video/ccextractor/default.nix
> @@ -29,6 +36,6 @@ stdenv.mkDerivation rec {
>      '';
>      platforms = platforms.unix;
>      license = licenses.gpl2;

gpl2Only or gpl2Plus?
