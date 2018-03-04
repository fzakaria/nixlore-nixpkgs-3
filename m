From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.8 -> 0.1.9
Date: Sun, 04 Mar 2018 11:39:53 +0000
Message-ID: <36286.rc172045793@nixpkgs.nixlore.dev>
In-Reply-To: <36286.patch.51ec5a3b5b95@nixpkgs.nixlore.dev>
References: <36286@nixpkgs.nixlore.dev> <36286.patch.51ec5a3b5b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36286#discussion_r172045793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
> @@ -2,7 +2,7 @@
>  
>  python.pkgs.buildPythonApplication rec {
>    name = "gixy-${version}";

Please specify `pname` instead.
