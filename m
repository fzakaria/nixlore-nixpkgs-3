From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write: init at 209
Date: Thu, 07 May 2020 18:57:53 +0000
Message-ID: <87196.rc421724768@nixpkgs.nixlore.dev>
In-Reply-To: <87196.patch.92a7245428a3@nixpkgs.nixlore.dev>
References: <87196@nixpkgs.nixlore.dev> <87196.patch.92a7245428a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87196#discussion_r421724768
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/write/default.nix b/pkgs/applications/editors/write/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchurl
> +, autoPatchelfHook
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "209";
> +  pname = "write-${version}";

```suggestion
  pname = "write";
```
