From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrb-338: init at 2026.1230.1552
Date: Tue, 08 Dec 2026 20:17:17 +0000
Message-ID: <593842.rc4847103804@nixpkgs.nixlore.dev>
In-Reply-To: <593842.rc4832922303@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev> <593842.rc4832922303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842#discussion_r4847103804
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208201717.EX1J5ri8htVAmRJYNtg6bHaatOLt3bPGsQpgKS0pKX4@z>

> diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  meta = {
> +    description = "ReBirth RB-338 reimplementation";
> +    homepage = "https://github.com/pingw33n/OpenRB-338";
> +    changelog = "https://github.com/pingw33n/OpenRB-338/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      gpl3Only
> +      ofl
> +      unfreeRedistributable

yes, the absence of any redistribution licence implies it is not, so I marked at unfree instead
