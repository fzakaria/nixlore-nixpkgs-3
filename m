From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-frameworks: 5.45 -> 5.46
Date: Mon, 14 May 2018 09:56:07 +0000
Message-ID: <40486.rc187895997@nixpkgs.nixlore.dev>
In-Reply-To: <40486.patch.140680846826@nixpkgs.nixlore.dev>
References: <40486@nixpkgs.nixlore.dev> <40486.patch.140680846826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40486#discussion_r187895997
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/ki18n.nix b/pkgs/development/libraries/kde-frameworks/ki18n.nix
> @@ -14,9 +14,5 @@ mkDerivation {
>    propagatedNativeBuildInputs = [ gettext python ];
>    buildInputs = [ qtdeclarative qtscript ];
>    patches = [

Why not remove patches completely?
