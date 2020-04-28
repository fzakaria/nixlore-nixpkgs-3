From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 0.17.0 -> 0.18.0
Date: Tue, 28 Apr 2020 16:09:15 +0000
Message-ID: <84661.rc416740034@nixpkgs.nixlore.dev>
In-Reply-To: <84661.patch.85738f6dab02@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev> <84661.patch.85738f6dab02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661#discussion_r416740034
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
> @@ -1,23 +1,33 @@
> [...]
>  
> -python2Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "hy";
> -  version = "0.17.0";
> -
> -  src = python2Packages.fetchPypi {
> +  version = "0.18.0";

usually there's a new line between version and src, otherwise LGTM
```suggestion
  version = "0.18.0";

```
