From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mailman, postorius, and hyperkitty to their respective latest versions
Date: Mon, 16 Dec 2019 19:07:08 +0000
Message-ID: <75782.rc358411298@nixpkgs.nixlore.dev>
In-Reply-To: <75782.patch.e51d3e0f1dff@nixpkgs.nixlore.dev>
References: <75782@nixpkgs.nixlore.dev> <75782.patch.e51d3e0f1dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75782#discussion_r358411298
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPythonPackage, fetchPypi, lib, authres, dnspython, dkimpy, publicsuffix }:

```suggestion
{ buildPythonPackage, fetchPypi, lib, isPy27, authres, dnspython, dkimpy, ipaddress, publicsuffix }:
```
