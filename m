From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-optimize: 0.6 -> 0.7.4
Date: Thu, 28 May 2020 05:43:49 +0000
Message-ID: <89013.rc431593760@nixpkgs.nixlore.dev>
In-Reply-To: <89013.patch.18d3975f3a0e@nixpkgs.nixlore.dev>
References: <89013@nixpkgs.nixlore.dev> <89013.patch.18d3975f3a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89013#discussion_r431593760
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , buildPythonPackage
>  , fetchFromGitHub

```suggestion
, fetchFromGitHub
, isPy27
```
