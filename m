From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.1.1 -> 27.2.1
Date: Tue, 28 Mar 2017 08:30:30 +0000
Message-ID: <24402.rc108362010@nixpkgs.nixlore.dev>
In-Reply-To: <24402.rc108356456@nixpkgs.nixlore.dev>
References: <24402@nixpkgs.nixlore.dev> <24402.rc108356456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24402#discussion_r108362010
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -3,20 +3,20 @@
> [...]
>  
>    src = fetchFromGitHub {
>      name   = "palemoon-src";
>      owner  = "MoonchildProductions";
>      repo   = "Pale-Moon";
> -    rev    = "a35936746069e6591181eb67e5f9ea094938bae5";
> +    rev    = version + "_Release";
>      sha256 = "0hns5993dh93brwz3z4xp1zp8n90x1hajxylv17zybpysax64jsk";

@rnhmjoj i meant the unchanged content hash making it confuse wrt the fixed output derivation
