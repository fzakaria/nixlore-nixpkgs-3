From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libical: 3.0.20 -> 4.0.9
Date: Thu, 24 Dec 2026 16:47:05 +0000
Message-ID: <606100.rc5048395345@nixpkgs.nixlore.dev>
In-Reply-To: <606100.patch.a31b37bed9d0@nixpkgs.nixlore.dev>
References: <606100@nixpkgs.nixlore.dev> <606100.patch.a31b37bed9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606100#discussion_r5048395345
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224164705.H_smWOHexMK3I8j611UEbMxnvJg1ifs3vVE2bB7tKto@z>

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
> @@ -5,7 +5,7 @@
>    gvm-libs,
>    icu,
>    lib,
> -  libical,
> +  libical_3,

```suggestion
  # https://github.com/greenbone/pg-gvm/issues/136
  libical_3,
```

Improves visibility a bit later.
