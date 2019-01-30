From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.coconut init at 1.4.0
Date: Wed, 30 Jan 2019 17:04:43 +0000
Message-ID: <54952.rc252349466@nixpkgs.nixlore.dev>
In-Reply-To: <54952.rc252345049@nixpkgs.nixlore.dev>
References: <54952@nixpkgs.nixlore.dev> <54952.rc252345049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952#discussion_r252349466
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, buildPythonPackage
> +, fetchurl
> +, prompt-toolkit
> +, pygments
> +, pyparsing
> +}:
> +
> +buildPythonPackage rec {

I think it is both (two different ways to call it - as a python import or the command line).
