From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: 2.57.0 -> 2.63.7
Date: Wed, 25 Nov 2026 19:45:33 +0000
Message-ID: <584613.rc4700020585@nixpkgs.nixlore.dev>
In-Reply-To: <584613.patch.5c2c9a14ebae@nixpkgs.nixlore.dev>
References: <584613@nixpkgs.nixlore.dev> <584613.patch.5c2c9a14ebae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584613#discussion_r4700020585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125194533.zN7Ae_InffwAUY_2409dzAuYQfykfp6QtvxLMM6RmqA@z>

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -27,14 +27,14 @@
>  
>  buildPythonPackage rec {
>    pname = "google-auth";
> -  version = "2.57.0";
> +  version = "2.62.0";

```suggestion
  version = "2.63.1";
```
