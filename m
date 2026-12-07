From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrb-338: init at 2026.1230.1552
Date: Mon, 07 Dec 2026 22:20:33 +0000
Message-ID: <593842.rc4832896396@nixpkgs.nixlore.dev>
In-Reply-To: <593842.patch.b762d77452b8@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev> <593842.patch.b762d77452b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842#discussion_r4832896396
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207222033.tZpUlhUtbtg6V8wzPiiV5gfKskWVTmuO66C7YKD0TqI@z>

> diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "ReBirth RB-338 reimplementation";
> +    homepage = "https://github.com/pingw33n/OpenRB-338";

```suggestion
    homepage = "https://pingw33n.github.io/OpenRB-338/";
```
