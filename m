From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 23:43:02 +0000
Message-ID: <31574.rc151285542@nixpkgs.nixlore.dev>
In-Reply-To: <31574.rc151239791@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev> <31574.rc151239791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#discussion_r151285542
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -4,13 +4,13 @@
>  
>  python2Packages.buildPythonApplication rec {
>    name = "certbot-${version}";
> -  version = "0.11.1";

I just ran the `acme` test successfully
