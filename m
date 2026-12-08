From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.panel: 1.10.0 -> 1.11.2, python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Tue, 08 Dec 2026 18:16:56 +0000
Message-ID: <599003.rc4845509440@nixpkgs.nixlore.dev>
In-Reply-To: <599003.patch.cb268f5a7484@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev> <599003.patch.cb268f5a7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003#discussion_r4845509440
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208181656.QOdIsSBn-boLMgtoKwYh8MS9K74SXInnRoo2KTjLarw@z>

> diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
> @@ -51,7 +50,6 @@ buildPythonPackage (finalAttrs: {
>      narwhals
>      nh3
>      packaging
> -    pandas

Keep `pandas` in. It's in the "recommended" dependencies and came up as needed when building and testing.
