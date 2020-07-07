From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: init at 0.18.2
Date: Tue, 07 Jul 2020 18:27:06 +0000
Message-ID: <78451.rc451061211@nixpkgs.nixlore.dev>
In-Reply-To: <78451.patch.5458f54a8301@nixpkgs.nixlore.dev>
References: <78451@nixpkgs.nixlore.dev> <78451.patch.5458f54a8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78451#discussion_r451061211
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -0,0 +1,33 @@
> +{ buildGoModule, go, lib, fetchFromGitHub, makeWrapper, ... }:

```suggestion
{ buildGoModule, go, lib, fetchFromGitHub, makeWrapper }:
```

Not used right?
