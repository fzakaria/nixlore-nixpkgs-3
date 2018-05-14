From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-frameworks: 5.45 -> 5.46
Date: Mon, 14 May 2018 09:59:37 +0000
Message-ID: <40486.rc187896966@nixpkgs.nixlore.dev>
In-Reply-To: <40486.rc187895997@nixpkgs.nixlore.dev>
References: <40486@nixpkgs.nixlore.dev> <40486.rc187895997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40486#discussion_r187896966
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/ki18n.nix b/pkgs/development/libraries/kde-frameworks/ki18n.nix
> @@ -14,9 +14,5 @@ mkDerivation {
>    propagatedNativeBuildInputs = [ gettext python ];
>    buildInputs = [ qtdeclarative qtscript ];
>    patches = [

Feels silly to have code churn around boilerplate that is likely to come back.
Anyway, I have removed it.
