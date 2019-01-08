From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot, acme: 0.24.0 -> 0.30.2
Date: Tue, 08 Jan 2019 16:43:12 +0000
Message-ID: <51690.rc246068508@nixpkgs.nixlore.dev>
In-Reply-To: <51690.patch.e79e038b095b@nixpkgs.nixlore.dev>
References: <51690@nixpkgs.nixlore.dev> <51690.patch.e79e038b095b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51690#discussion_r246068508
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -4,13 +4,13 @@
>  
>  pythonPackages.buildPythonApplication rec {

While we're at it, can we use `python3Packages`?
