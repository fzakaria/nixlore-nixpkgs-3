From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 09:04:29 +0000
Message-ID: <26805.rc123960438@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc123893022@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc123893022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123960438
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
> @@ -23,13 +22,13 @@ stdenv.mkDerivation {
>      ./CVE-2015-7697.diff
>      ./CVE-2014-9913.patch
>      ./CVE-2016-9844.patch
> +    ./cross-cc.patch;

What I meant the trailing semicolon might be unintended, isn't it?
