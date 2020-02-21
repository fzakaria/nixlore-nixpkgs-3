From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-mfa: init at v0.0.12
Date: Fri, 21 Feb 2020 06:21:12 +0000
Message-ID: <80686.rc382414722@nixpkgs.nixlore.dev>
In-Reply-To: <80686.patch.1657fed0c8cf@nixpkgs.nixlore.dev>
References: <80686@nixpkgs.nixlore.dev> <80686.patch.1657fed0c8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80686#discussion_r382414722
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aws-mfa/default.nix b/pkgs/tools/security/aws-mfa/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "aws-mfa";
> +  version = "0.0.12";
> +  format = "wheel";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit version format;
> +

```suggestion
```
