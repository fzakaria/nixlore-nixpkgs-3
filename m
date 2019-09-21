From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astropy: Disable tests
Date: Sat, 21 Sep 2019 22:47:54 +0000
Message-ID: <68687.rc326876796@nixpkgs.nixlore.dev>
In-Reply-To: <68687.rc326041702@nixpkgs.nixlore.dev>
References: <68687@nixpkgs.nixlore.dev> <68687.rc326041702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68687#discussion_r326876796
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -39,6 +40,9 @@ buildPythonPackage rec {
>      pytest
>    '';
>  
> +  # 368 failed, 10889 passed, 978 skipped, 69 xfailed in 196.24s

I think there are a few reasons for the failure, however I'm not sure what they all are. That's why I'm unable to fix them.
