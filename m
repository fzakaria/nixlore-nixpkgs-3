From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/gnome: update wrapper args example, remove proliferated uses
Date: Wed, 11 Dec 2019 23:31:53 +0000
Message-ID: <75465.rc356891081@nixpkgs.nixlore.dev>
In-Reply-To: <75465.patch.7ab19b15179d@nixpkgs.nixlore.dev>
References: <75465@nixpkgs.nixlore.dev> <75465.patch.7ab19b15179d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75465#discussion_r356891081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -219,9 +219,9 @@ mkDerivation {
>    dontWrapGApps = true;
>  
>    # Arguments to be passed to `makeWrapper`, only used by qt5’s mkDerivation

Maybe we should mention `wrapQtAppsHook` instead of `mkDerivation` https://github.com/NixOS/nixpkgs/pull/71089
