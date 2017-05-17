From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icdiff: 1.7.3 -> 1.9.0
Date: Wed, 17 May 2017 06:47:35 +0000
Message-ID: <25847.rc116921831@nixpkgs.nixlore.dev>
In-Reply-To: <25847.patch.e75297abbad9@nixpkgs.nixlore.dev>
References: <25847@nixpkgs.nixlore.dev> <25847.patch.e75297abbad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25847#discussion_r116921831
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/icdiff/default.nix b/pkgs/tools/text/icdiff/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildPythonApplication rec {

This should be also moved out of `pythonPackages` to `all-packages`. It is not a python library therefor does not needs to be build against different versions of python.
