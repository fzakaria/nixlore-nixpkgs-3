From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: rpl
Date: Tue, 30 Jan 2018 10:19:50 +0000
Message-ID: <34413.c361547568@nixpkgs.nixlore.dev>
In-Reply-To: <34413@nixpkgs.nixlore.dev>
References: <34413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34413#issuecomment-361547568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about doing that yourself? A simple `buildPythonApplication` and copying the man page to the right place (in `postInstall`) should do the trick.
See https://nixos.org/nixpkgs/manual/#building-packages-and-applications and grep for `pythonPackages.callPackage` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix.
