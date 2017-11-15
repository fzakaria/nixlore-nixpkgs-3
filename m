From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 20:14:53 +0000
Message-ID: <31574.rc151239791@nixpkgs.nixlore.dev>
In-Reply-To: <31574.r76915401@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev> <31574.r76915401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#discussion_r151239791
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -4,13 +4,13 @@
>  
>  python2Packages.buildPythonApplication rec {
>    name = "certbot-${version}";
> -  version = "0.11.1";

simp_le and thus security.acme need to be tested
