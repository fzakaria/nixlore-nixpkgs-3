From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailpile: 0.4.1 -> 0.5.2
Date: Wed, 22 Feb 2017 06:18:56 +0000
Message-ID: <23058.rc102390863@nixpkgs.nixlore.dev>
In-Reply-To: <23058.rc102358481@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev> <23058.rc102358481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058#discussion_r102390863
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -2,12 +2,12 @@
>  
>  python2Packages.buildPythonApplication rec {
>    name = "mailpile-${version}";
> -  version = "0.4.1";
> +  version = "0.5.2";
>  
>    src = fetchgit {

The repo uses git submodules which aren't included in the Github tarball.
