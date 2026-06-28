From: "sometreee" <sometreee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 28 Jun 2026 18:29:18 +0000
Message-ID: <533760.rc3488345078@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3488345078
X-GitHub-Login: sometreee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260628182918.xjiUw51qb72CFONwQjv-zsdThgZMJxKETt7Hod2f0_E@z>

> diff --git a/pkgs/servers/web-apps/oxibooru/server.nix b/pkgs/servers/web-apps/oxibooru/server.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # Test relies on .env
> +  doCheck = false;
> +
> +  passthru.tests.oxibooru = nixosTests.oxibooru;
> +
> +  meta = {
> +    description = "Server of Oxibooru, an image board engine based on Szurubooru";
> +    homepage = "https://github.com/rr-/szurubooru";

```suggestion
    homepage = "https://github.com/liamw1/oxibooru";
```
