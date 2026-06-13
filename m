From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:07:03 +0000
Message-ID: <513364.rc3408674798@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.4723cb28b3b9@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.4723cb28b3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408674798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613220703.8CD6PUb257maJB0lnoHdBXSNDMjRnSSWWu0keAF30ao@z>

> diff --git a/nixos/modules/programs/linuxcnc.nix b/nixos/modules/programs/linuxcnc.nix
> @@ -0,0 +1,50 @@
> [...]
> +          inherit program;
> +          setuid = true;
> +          source = lib.meta.getExe' cfg.package "${program}-nosetuid";
> +        };
> +      })
> +    );
> +
> +    # Make all LinuxCNC programs and required tools available

```suggestion
```
