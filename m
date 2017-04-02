From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evopedia: Cosmetic
Date: Sun, 02 Apr 2017 18:10:48 +0000
Message-ID: <24569.rc109315667@nixpkgs.nixlore.dev>
In-Reply-To: <24569.rc109314990@nixpkgs.nixlore.dev>
References: <24569@nixpkgs.nixlore.dev> <24569.rc109314990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24569#discussion_r109315667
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

Huh. I thought it doesn't usually happen but this time it did.
