From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Tue, 22 Aug 2017 00:05:40 +0000
Message-ID: <28376.rc134358689@nixpkgs.nixlore.dev>
In-Reply-To: <28376.patch.b0a28f53bac9@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev> <28376.patch.b0a28f53bac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#discussion_r134358689
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -6,6 +6,7 @@
>  , enableAsioLib ? false, boost ? null
>  , enableGetAssets ? false, libxml2 ? null
>  , enableJemalloc ? false, jemalloc ? null
> +, enableApp ? false

You could alternatively put the apps into their own output. Adding bin to outputs might suffice.
