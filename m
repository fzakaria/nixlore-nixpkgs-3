From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Fri, 15 May 2020 11:03:31 +0000
Message-ID: <87369.rc425727661@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485059@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r425727661
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urserver.nix b/nixos/modules/services/x11/urserver.nix
> @@ -0,0 +1,72 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable Unified Remote server.
> +      '';
> +    };
> +
> +    usedTCPPorts = mkOption {

Ok, I followed your suggestions. Didn't know about the `types.port` thing!
