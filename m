From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoptodesk: init at 1.46.99
Date: Sat, 28 Feb 2026 19:35:12 +0000
Message-ID: <495142.rc2867805029@nixpkgs.nixlore.dev>
In-Reply-To: <495142.patch.57684a80e61c@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev> <495142.patch.57684a80e61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142#discussion_r2867805029
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260228193512.KHDQPpZL27MUL0mvyRJm05a9AbcDpN7ShnIFXLUwj9A@z>

> diff --git a/pkgs/by-name/ho/hoptodesk/package.nix b/pkgs/by-name/ho/hoptodesk/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    stdenv.cc.cc.lib
> +    systemd
> +    xdotool
> +    libxrandr
> +  ];
> +
> +  unpackCmd = "dpkg-deb -x $curSrc source";
> +  sourceRoot = "source";

```suggestion
```
should be no need
