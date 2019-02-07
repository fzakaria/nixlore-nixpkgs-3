From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jenkins: 1.3.0 -> 1.4.0
Date: Thu, 07 Feb 2019 00:04:02 +0000
Message-ID: <55340.rc254502867@nixpkgs.nixlore.dev>
In-Reply-To: <55340.patch.fb79b89c770a@nixpkgs.nixlore.dev>
References: <55340@nixpkgs.nixlore.dev> <55340.patch.fb79b89c770a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55340#discussion_r254502867
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
> @@ -11,28 +11,29 @@
>  , testscenarios
>  , testrepository
>  , kerberos
> +, requests
> +, unittest2

```suggestion
```
