From: "DevElCuy" <DevElCuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Mon, 08 Jul 2019 14:59:32 +0000
Message-ID: <51161.rc301141994@nixpkgs.nixlore.dev>
In-Reply-To: <51161.rc301051745@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev> <51161.rc301051745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#discussion_r301141994
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -10,14 +10,14 @@
>  
>  stdenv.mkDerivation rec {
>    name = "palemoon-${version}";

I see that a lot of other packages use this formula instead:

    pname = "myname";
    name = "${pname}-${version}";
