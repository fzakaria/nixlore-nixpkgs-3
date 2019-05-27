From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docear: init at 1.2.0
Date: Mon, 27 May 2019 01:21:21 +0000
Message-ID: <61817.rc287624309@nixpkgs.nixlore.dev>
In-Reply-To: <61817.rc287621736@nixpkgs.nixlore.dev>
References: <61817@nixpkgs.nixlore.dev> <61817.rc287621736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61817#discussion_r287624309
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -0,0 +1,48 @@
> +{stdenv, fetchurl, runtimeShell
> +, oraclejre

This has been checked. One of it's components needs "sun-jre". If running with OpenJDK it fails to start.
