From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: restrict network access to Gotenberg & Tika
Date: Mon, 21 Dec 2026 02:19:42 +0000
Message-ID: <605296.rc4996350370@nixpkgs.nixlore.dev>
In-Reply-To: <605296.patch.5dc801f3f472@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev> <605296.patch.5dc801f3f472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296#discussion_r4996350370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221021942.FkthjL5cPTkBOaSZ393OvZil9JvTm9yGfWWmRV80avw@z>

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -773,11 +773,15 @@ in
>            # https://github.com/paperless-ngx/paperless-ngx/blob/v3.3.1/docker/compose/docker-compose.sqlite-tika.yml#L64-L66
>            chromium.disableJavascript = true;
>            extraArgs = [ "--chromium-allow-list=^file:///tmp/.*" ];
> +          # https://github.com/paperless-ngx/paperless-ngx/commit/6e7154ef648359bc8d042dc5d2f4be31654f2b90

```suggestion
```
