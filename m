From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Fri, 18 Dec 2026 07:34:59 +0000
Message-ID: <601630.rc4974299701@nixpkgs.nixlore.dev>
In-Reply-To: <601630.rc4963234554@nixpkgs.nixlore.dev>
References: <601630@nixpkgs.nixlore.dev> <601630.rc4963234554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630#discussion_r4974299701
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218073459.YNvOt2YBShxHt0RabSRkz6SBubpnDE1g2eIL6sqHkyQ@z>

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -12,6 +12,11 @@
>    electron,
>    makeWrapper,
>    nix-update-script,
> +
> +  moduleLibraries ? [

Changed meaning of `moduleLibraries`
