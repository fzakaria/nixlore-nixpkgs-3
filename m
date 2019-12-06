From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: add zha
Date: Fri, 06 Dec 2019 20:52:36 +0000
Message-ID: <75111.rc355025469@nixpkgs.nixlore.dev>
In-Reply-To: <75111.patch.f85c237fa24d@nixpkgs.nixlore.dev>
References: <75111@nixpkgs.nixlore.dev> <75111.patch.f85c237fa24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75111#discussion_r355025469
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-deconz/default.nix b/pkgs/development/python-modules/zigpy-deconz/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, pyserial-asyncio, zigpy

this doesnt exist, did you meant pytest-asyncio?
```suggestion
, pyserial-asyncio, zigpy
```
