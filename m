From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-i3ipc: init at 1.3.0
Date: Sat, 25 Nov 2017 16:17:32 +0000
Message-ID: <32030.rc153049076@nixpkgs.nixlore.dev>
In-Reply-To: <32030.patch.cf2c587ddb4b@nixpkgs.nixlore.dev>
References: <32030@nixpkgs.nixlore.dev> <32030.patch.cf2c587ddb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32030#discussion_r153049076
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -0,0 +1,28 @@
> +{ pkgs, buildPythonPackage, enum-compat }:
> +
> +let
> +  version = "1.3.0";
> +  sha256 = "1rw9mq18np6bf8xp8vvc21bi5q8xjmj8dck2vsa1hy8bk434259m";
> +
> +in buildPythonPackage rec {
> +  name = "i3ipc-${version}";

```
pname = "i3ipc";
version = "1.3.0";
```
no need for name
