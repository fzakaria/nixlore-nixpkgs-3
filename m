From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 18:18:13 +0000
Message-ID: <36657.rc173526763@nixpkgs.nixlore.dev>
In-Reply-To: <36657.patch.82c6426916f0@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev> <36657.patch.82c6426916f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#discussion_r173526763
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/apulse/default.nix b/pkgs/misc/apulse/default.nix
> @@ -7,8 +10,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "i-rinat";
>      repo = "apulse";
> -    rev = "v${version}";
> -    sha256 = "16l278q0czca2794fj388ql6qn1zrw24a0p6k7bayrrf5h32fdzd";
> +    rev = "602b3a02b4b459d4652a3a0a836fab6f892d4080";

Shouldn't version gain a suffix in that case?
