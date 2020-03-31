From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Tue, 31 Mar 2020 15:25:24 +0000
Message-ID: <79343.rc401003521@nixpkgs.nixlore.dev>
In-Reply-To: <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r401003521
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +        $out/opt/rgp/$prog \
> +        $out/bin/$prog \
> +        --prefix LD_LIBRARY_PATH : $out/opt/rgp/qt/lib
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Radeon GPU Profiler (RGP) is a tool from AMD that allows for deep inspection of GPU workloads";

See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
