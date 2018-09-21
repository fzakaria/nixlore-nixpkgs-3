From: "roelvandijk" <roelvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Fri, 21 Sep 2018 07:42:27 +0000
Message-ID: <47009.rc219408804@nixpkgs.nixlore.dev>
In-Reply-To: <47009.rc219330325@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev> <47009.rc219330325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#discussion_r219408804
X-GitHub-Login: roelvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openrazer/daemon.nix b/pkgs/os-specific/linux/openrazer/daemon.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  outputs = [ "out" "man" ];
> +
> +  src = fetchFromGitHub openrazerSrc.github;
> +  sourceRoot = "source/daemon";
> +  patches = [
> +    # https://github.com/openrazer/openrazer/pull/681
> +    ./openrazer_python_daemon_script.patch

Done
