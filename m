From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Fri, 27 Nov 2026 15:08:40 +0000
Message-ID: <589177.rc4720977095@nixpkgs.nixlore.dev>
In-Reply-To: <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4720977095
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127150840.bDXWbtYZgQMWBkfL1C7AbXTlKkXiHKZXRl9Ae2B_Il8@z>

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      -exec install -Dm644 -t $out/share/java {} +
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Build Framework";
> +    homepage = "https://www.rpgframework.de";

I'd like a bit more explanation here about how this toolchain fits together. This page claims to be talking about an application called Genesis, not rpgframework. Clearly they're related, but it's unclear how.
