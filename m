From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-my-aws: add runtime dependencies
Date: Tue, 29 Dec 2020 02:05:30 +0000
Message-ID: <79752.rc549542124@nixpkgs.nixlore.dev>
In-Reply-To: <79752.patch.cd5d508fdd34@nixpkgs.nixlore.dev>
References: <79752@nixpkgs.nixlore.dev> <79752.patch.cd5d508fdd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79752#discussion_r549542124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bash-my-aws/default.nix b/pkgs/tools/admin/bash-my-aws/default.nix
> @@ -1,6 +1,10 @@
>  { stdenv
> +, lib
> +, makeWrapper
>  , awscli
>  , jq
> +, unixtools
> +, coreutils

```suggestion
```
Unused.
