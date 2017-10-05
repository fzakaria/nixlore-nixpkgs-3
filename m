From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: init at 0.1.7
Date: Thu, 05 Oct 2017 07:44:25 +0000
Message-ID: <30105.rc142868150@nixpkgs.nixlore.dev>
In-Reply-To: <30105.rc142867413@nixpkgs.nixlore.dev>
References: <30105@nixpkgs.nixlore.dev> <30105.rc142867413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30105#discussion_r142868150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  checkPhase = "ctest";
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(

Oops, I meant to request changes.
