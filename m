From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Thu, 03 Jan 2019 12:56:19 +0000
Message-ID: <52647.rc244991164@nixpkgs.nixlore.dev>
In-Reply-To: <52647.rc244172661@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.rc244172661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r244991164
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pipreqs/default.nix b/pkgs/tools/misc/pipreqs/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, pythonPackages }:

@dotlambda It works fine on both with pipreqs packaged by python2. It fails on python2 code when packaging pipreqs with python3 .
