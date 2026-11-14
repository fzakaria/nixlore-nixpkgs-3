From: "indium114" <indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Sat, 14 Nov 2026 21:07:05 +0000
Message-ID: <573087.rc4575650376@nixpkgs.nixlore.dev>
In-Reply-To: <573087.r5907159672@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev> <573087.r5907159672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#discussion_r4575650376
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114210705.0JSxQCEEZuctLayTPKvVxBAsxkCrHz7fAnCOwbH6JiQ@z>

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    hash = "sha256-bCb1vN9LkwkuAjshp6Gq6cibMSUXl6ltzpVThlcrE+s=";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_12;
> +    fetcherVersion = 5;
> +    hash = "sha256-1tgo7mxHHz2J5BT3NCSKONZIhwg5ouyZbtv5vBkhRn8=";

```suggestion
    hash = "sha256-rgs9DIhzCzMtP9TcefnYRxQaC6UKBUMlxFySDc21Ypc=";
```
