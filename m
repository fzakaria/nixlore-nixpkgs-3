From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:11:54 +0000
Message-ID: <513364.rc3408737463@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408665096@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408665096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408737463
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613231154.bWbVZfAWX2OI3XuMM3zbaX-xaKhlZQ0B9t97sGzQTYw@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +  enableQt ? false,
> +}:
> +
> +let
> +  pythonEnv = (
> +    python3.withPackages (
> +      ps:
> +      [

Adjusted accordingly.
