From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan: init at unstable-2020-01-16
Date: Mon, 03 Aug 2020 19:55:03 +0000
Message-ID: <78998.rc464629431@nixpkgs.nixlore.dev>
In-Reply-To: <78998.rc464600653@nixpkgs.nixlore.dev>
References: <78998@nixpkgs.nixlore.dev> <78998.rc464600653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78998#discussion_r464629431
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/doc
> +    # Install Script Files:
> +    # *.pm files
> +    for i in *.pm; do

Thanks for providing most the text for [the issue](https://github.com/raboof/realtimeconfigquickscan/issues/37)!
