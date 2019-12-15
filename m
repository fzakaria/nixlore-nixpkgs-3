From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/gnome: update wrapper args example, remove proliferated uses
Date: Sun, 15 Dec 2019 05:13:04 +0000
Message-ID: <75465.rc357954090@nixpkgs.nixlore.dev>
In-Reply-To: <75465.rc356891081@nixpkgs.nixlore.dev>
References: <75465@nixpkgs.nixlore.dev> <75465.rc356891081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75465#discussion_r357954090
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -219,9 +219,9 @@ mkDerivation {
>    dontWrapGApps = true;
>  
>    # Arguments to be passed to `makeWrapper`, only used by qt5’s mkDerivation

I'm not sure, ideally we'd do that when the change actually happens.
Currently people should be using `mkDerivation`, and there's not code committed that has made it "deprecated". Activity in the regard probably needs to pickup again sometime next year (hopefully in 20.03 or later).
