From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kdepim 17.08
Date: Fri, 25 Aug 2017 21:02:56 +0000
Message-ID: <28418.rc135352819@nixpkgs.nixlore.dev>
In-Reply-To: <28418.rc135011223@nixpkgs.nixlore.dev>
References: <28418@nixpkgs.nixlore.dev> <28418.rc135011223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28418#discussion_r135352819
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/grantleetheme/grantlee-merge-theme-dirs.patch b/pkgs/applications/kde/grantleetheme/grantlee-merge-theme-dirs.patch
> @@ -44,17 +44,6 @@ Index: grantleetheme-17.04.0/src/grantleetheme.cpp
>       loader->setTheme(dirName);
>   
>       if (!sEngine) {
> -@@ -102,9 +105,7 @@ QString ThemePrivate::errorTemplate(cons

The purpose of this part is unclear to me. The patch as it was was reverting an improvement, namely the check for a null pointer.
