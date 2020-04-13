From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Mon, 13 Apr 2020 00:22:19 +0000
Message-ID: <84973.rc407271159@nixpkgs.nixlore.dev>
In-Reply-To: <84973.patch.a48804d24b5b@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev> <84973.patch.a48804d24b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#discussion_r407271159
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aadict/default.nix b/pkgs/development/python-modules/aadict/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, six
> +, nose
> +, coverage
> +}:

```suggestion
}:

```
