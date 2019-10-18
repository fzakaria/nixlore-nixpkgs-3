From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Fri, 18 Oct 2019 11:28:47 +0000
Message-ID: <71291.rc336444586@nixpkgs.nixlore.dev>
In-Reply-To: <71291.patch.38e84151e04f@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.patch.38e84151e04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r336444586
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -2,25 +2,27 @@
> [...]
>      cryptography
> +    distro
>      josepy
>      parsedatetime
>      psutil
>      pyRFC3339
>      pyopenssl
> +    pytest

Shouldn't this go to `checkInputs`?
