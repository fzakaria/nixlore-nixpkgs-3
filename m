From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 15:25:47 +0000
Message-ID: <87914.rc426273609@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426266455@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426266455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426273609
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    cp Jamulus $out/bin/Jamulus
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Enables musicians to perform real-time jam sessions over the internet. You also need to enable JACK and should enable several real-time optimizations. See project website for details";

moved sentence 2 and 3 to longDescription
