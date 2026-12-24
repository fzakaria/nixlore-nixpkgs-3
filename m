From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renode-bin, renode-unstable-bin: remove
Date: Thu, 24 Dec 2026 14:57:34 +0000
Message-ID: <600583.rc5047502591@nixpkgs.nixlore.dev>
In-Reply-To: <600583.patch.74c01375cd59@nixpkgs.nixlore.dev>
References: <600583@nixpkgs.nixlore.dev> <600583.patch.74c01375cd59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600583#discussion_r5047502591
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
> @@ -13,6 +13,7 @@ renode.overrideAttrs (
>    finalAttrs: old: {
>      pname = "renode-unstable";
>      version = "1.17.1-unstable-2026-12-23";
> +    pos = __curPos;

TIL. This was a deep-dive to verify, but LGTM.
