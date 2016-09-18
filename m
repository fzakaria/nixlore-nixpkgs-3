From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-pass: 1.3.2 -> 1.4.3
Date: Sun, 18 Sep 2016 21:09:02 +0000
Message-ID: <18705.rc79315080@nixpkgs.nixlore.dev>
In-Reply-To: <18705.rc79290865@nixpkgs.nixlore.dev>
References: <18705@nixpkgs.nixlore.dev> <18705.rc79290865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18705#discussion_r79315080
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
> @@ -1,15 +1,14 @@
> [...]
> -  version = "1.3.2";
> +  version = "1.4.3";
>  
> -  src = fetchgit {
> -    url = "https://github.com/carnager/rofi-pass";
> -    rev = "refs/tags/${version}";
> -    sha256 = "1xqp8s0yyjs2ca9mf8lbz8viwl9xzxf5kk1v68v9hqdgxj26wgls";
> +  src = fetchurl {

I think that, for quite some time now, that is not the case anymore.
