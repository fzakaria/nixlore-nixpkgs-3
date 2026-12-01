From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gameconf: init at version 1.0.0
Date: Tue, 01 Dec 2026 15:31:48 +0000
Message-ID: <545202.rc4756546916@nixpkgs.nixlore.dev>
In-Reply-To: <545202.patch.c85ca730a137@nixpkgs.nixlore.dev>
References: <545202@nixpkgs.nixlore.dev> <545202.patch.c85ca730a137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545202#discussion_r4756546916
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201153148.YOjRwuCSB5zcENGtqwMxF8OurQQRyl83b3ZKtzN20rI@z>

> diff --git a/pkgs/by-name/ga/gameconf/package.nix b/pkgs/by-name/ga/gameconf/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    inherit (finalAttrs) src pname version;
> +    fetchAll = true;
> +    hash = "sha256-Rem8TXZz/UFgqqN8D+3SeTgBc5XFdhTIwpoVy+mJHOQ=";
> +  };
> +  #zigBuildFlags = [
> +  #  "--system"
> +  #  "${finalAttrs.zigDeps}"
> +  #];

```suggestion

```
