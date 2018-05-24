From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmailieer: 0.6 -> 0.8
Date: Thu, 24 May 2018 16:18:28 +0000
Message-ID: <40997.rc190648133@nixpkgs.nixlore.dev>
In-Reply-To: <40997.patch.39335460bbf2@nixpkgs.nixlore.dev>
References: <40997@nixpkgs.nixlore.dev> <40997.patch.39335460bbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40997#discussion_r190648133
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gmailieer/default.nix b/pkgs/applications/networking/gmailieer/default.nix
> @@ -2,13 +2,13 @@
>  
>  python3Packages.buildPythonApplication rec {
>    name = "gmailieer";

Please append the version to `name` here.
