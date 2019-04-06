From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: init at 8.0.0
Date: Sat, 06 Apr 2019 01:22:47 +0000
Message-ID: <58512.rc272778325@nixpkgs.nixlore.dev>
In-Reply-To: <58512.rc272299756@nixpkgs.nixlore.dev>
References: <58512@nixpkgs.nixlore.dev> <58512.rc272299756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58512#discussion_r272778325
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5620,6 +5620,7 @@ in
>    };
>  
>    solr = callPackage ../servers/search/solr { };

@srhb all good to merge now?
