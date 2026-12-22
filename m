From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client6: init at 6.0.3
Date: Tue, 22 Dec 2026 18:14:54 +0000
Message-ID: <605954.rc5021834784@nixpkgs.nixlore.dev>
In-Reply-To: <605954.patch.bab90e2a0030@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev> <605954.patch.bab90e2a0030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954#discussion_r5021834784
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222181454.zS_N7P3Kzhzx-8O4arI3hRhkstfjnw7dm9HlT0o3Y5w@z>

> diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    homepage = "https://owncloud.org";
> +    changelog = "https://github.com/owncloud/client/releases/tag/v${version}";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ hellwolf ];
> +    mainProgram = "owncloud";
> +    platforms = lib.platforms.unix;
> +  };
> +}

```suggestion
})
```
