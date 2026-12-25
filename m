From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Fri, 25 Dec 2026 20:06:43 +0000
Message-ID: <544657.rc5056909171@nixpkgs.nixlore.dev>
In-Reply-To: <544657.patch.8a72ef258f6b@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.patch.8a72ef258f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5056909171
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225200643.TWWR6wnkKfL8VUXvEH311ef1MbIJhpB8pC2h0bLg9z0@z>

> diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +        scroll only supports a scrolling layout similar to PaperWM.
> +        scroll works very similarly to hyprscroller and is mostly compatible with
> +        Sway configurations aside from the window layout. It adds some features
> +        such as animations, overview and jump modes, Lua scripting, trails and
> +        trailmarks or pinning windows.
> +      '';
> +      homepage = "https://github.com/dawsers/scroll";
> +      changelog = "https://github.com/dawsers/scroll/tag/${finalAttrs.version}";

```suggestion
      changelog = "https://github.com/dawsers/scroll/releases/tag/${finalAttrs.version}";
```
