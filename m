From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: decorator: fix Python 2 build
Date: Tue, 18 Feb 2020 17:25:55 +0000
Message-ID: <80435.rc380821875@nixpkgs.nixlore.dev>
In-Reply-To: <80435.patch.36128d716c38@nixpkgs.nixlore.dev>
References: <80435@nixpkgs.nixlore.dev> <80435.patch.36128d716c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80435#discussion_r380821875
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decorator/default.nix b/pkgs/development/python-modules/decorator/default.nix
> @@ -1,5 +1,6 @@
>  { lib
>  , buildPythonPackage

```suggestion
, buildPythonPackage
, isPy27
```
