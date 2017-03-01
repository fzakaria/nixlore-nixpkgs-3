From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailpile: 0.4.1 -> 0.5.2
Date: Wed, 01 Mar 2017 09:02:47 +0000
Message-ID: <23058.rc103636942@nixpkgs.nixlore.dev>
In-Reply-To: <23058.rc102358481@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev> <23058.rc102358481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058#discussion_r103636942
X-GitHub-Login: spinus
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

hmm, I moved to fetchFromGitHub but it still building, I'll try to verify later if it's working
