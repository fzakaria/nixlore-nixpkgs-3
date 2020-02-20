From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Thu, 20 Feb 2020 04:55:56 +0000
Message-ID: <76886.rc381753007@nixpkgs.nixlore.dev>
In-Reply-To: <76886.patch.b9262d18fb2f@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.patch.b9262d18fb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r381753007
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, buildPythonPackage, fetchPypi,

```suggestion
{ lib, buildPythonPackage, fetchPypi, isPy27
```
