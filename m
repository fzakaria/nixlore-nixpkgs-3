From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 23:25:34 +0000
Message-ID: <48423.rc234820193@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc234789900@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc234789900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234820193
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      rev = "v${version}";
> +      inherit sha256;
> +    };
> +
> +    buildInputs = [
> +      btrfs-progs               # for btrfs/ioctl.h
> +      utillinux                 # for uuid.h
> +      pythonPackages.markdown   # documentation build

Done. (Not sure why git's conversation view still shows the old diff -- maybe because the line was just moved, but not changed?)
