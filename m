From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: init at 1.3
Date: Sat, 07 Dec 2019 15:09:14 +0000
Message-ID: <73815.rc355126521@nixpkgs.nixlore.dev>
In-Reply-To: <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
References: <73815@nixpkgs.nixlore.dev> <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73815#discussion_r355126521
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenmonitor/default.nix b/pkgs/os-specific/linux/zenmonitor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    install zenmonitor -Dt $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Monitoring software for AMD Zen-based CPUs";
> +    homepage = "https://github.com/ocerman/zenmonitor";

You can remove the quotes here.
