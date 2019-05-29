From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Wed, 29 May 2019 10:13:18 +0000
Message-ID: <61979.rc288492936@nixpkgs.nixlore.dev>
In-Reply-To: <61979.rc288227518@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.rc288227518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r288492936
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23750,6 +23750,8 @@ in
>  
>    ib-controller = callPackage ../applications/office/ib/controller { jdk=oraclejdk8; };
>  
> +  vnote = libsForQt5.callPackage ../applications/office/vnote { };

Both works, please tell me what is the preferred way. `libsForQt5` or `qt5`?
