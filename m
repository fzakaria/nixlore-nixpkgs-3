From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add package set for graalpython 3.7
Date: Sun, 20 Oct 2019 14:07:24 +0000
Message-ID: <71441.rc336780376@nixpkgs.nixlore.dev>
In-Reply-To: <71441@nixpkgs.nixlore.dev>
References: <71441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71441#discussion_r336780376
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18138,7 +18138,7 @@ in
>    echoip = callPackage ../servers/echoip { };
>  
>    eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse {
> -    jdk = jdk11;

oops
