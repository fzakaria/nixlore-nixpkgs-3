From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.hpack: fix build
Date: Tue, 19 Mar 2019 21:06:23 +0000
Message-ID: <57808.rc267097271@nixpkgs.nixlore.dev>
In-Reply-To: <57808.rc266251980@nixpkgs.nixlore.dev>
References: <57808@nixpkgs.nixlore.dev> <57808.rc266251980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57808#discussion_r267097271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hpack/default.nix b/pkgs/development/python-modules/hpack/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>  
>    buildInputs = [ glibcLocales ];

I'll add a comment that it's for 3.6.
