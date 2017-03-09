From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nltk: init at 3.2.2
Date: Thu, 09 Mar 2017 08:04:29 +0000
Message-ID: <23659.rc105104807@nixpkgs.nixlore.dev>
In-Reply-To: <23659.rc105104374@nixpkgs.nixlore.dev>
References: <23659@nixpkgs.nixlore.dev> <23659.rc105104374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23659#discussion_r105104807
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -283,6 +283,35 @@ in {
>    # version of nixpart.
>    nixpart0 = callPackage ../tools/filesystems/nixpart/0.4 { };
>  
> +  nltk = buildPythonPackage rec {

Oh, I missed that. Will fix!
