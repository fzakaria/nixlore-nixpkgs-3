From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayback_machine_downloader: init at 2.2.1
Date: Tue, 27 Aug 2019 08:29:08 +0000
Message-ID: <67533.rc317955017@nixpkgs.nixlore.dev>
In-Reply-To: <67533.patch.0cad45b8511b@nixpkgs.nixlore.dev>
References: <67533@nixpkgs.nixlore.dev> <67533.patch.0cad45b8511b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67533#discussion_r317955017
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wayback_machine_downloader/default.nix b/pkgs/applications/networking/wayback_machine_downloader/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  exes = [ "wayback_machine_downloader" ];
> +  gemdir = ./.;
> +
> +  passthru.updateScript = bundlerUpdateScript "wayback_machine_downloader";
> +
> +  meta = with lib; {
> +    description =
> +      "Download an entire website from the Internet Archive Wayback Machine.";

Please keep it on one line.
