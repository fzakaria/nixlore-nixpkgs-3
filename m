From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evopedia: Cosmetic
Date: Sun, 02 Apr 2017 17:47:29 +0000
Message-ID: <24569.rc109314990@nixpkgs.nixlore.dev>
In-Reply-To: <24569.patch.b320e310d319@nixpkgs.nixlore.dev>
References: <24569@nixpkgs.nixlore.dev> <24569.patch.b320e310d319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24569#discussion_r109314990
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/evopedia/default.nix b/pkgs/applications/misc/evopedia/default.nix
> @@ -1,23 +1,24 @@
> [...]
> -  src = fetchgit {
> -    url = https://github.com/evopedia/evopedia_qt;
> -    rev = "refs/tags/v${version}";
> +  src = fetchFromGitHub {
> +    owner = "evopedia";
> +    repo = "evopedia_qt";
> +    rev = "v${version}";
>      sha256 = "0snp5qiywj306kfaywvkl7j34fivgxcb8dids1lzmbqq5xcpqqvc";

The hash shouldn't stay the same.
