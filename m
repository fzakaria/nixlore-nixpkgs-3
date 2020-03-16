From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Mon, 16 Mar 2020 22:02:50 +0000
Message-ID: <82753.rc393334570@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc393329076@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc393329076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r393334570
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15534,6 +15534,8 @@ in
>  
>    moodle = callPackage ../servers/web-apps/moodle { };
>  
> +  engelsystem = callPackage ../servers/web-apps/engelsystem { };

I hope I have the right place now
