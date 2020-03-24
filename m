From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable swiftshader by default.
Date: Tue, 24 Mar 2020 21:52:04 +0000
Message-ID: <83304.rc397483884@nixpkgs.nixlore.dev>
In-Reply-To: <83304.rc397397573@nixpkgs.nixlore.dev>
References: <83304@nixpkgs.nixlore.dev> <83304.rc397397573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83304#discussion_r397483884
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -244,7 +244,7 @@ let
>        is_clang = stdenv.cc.isClang;
>        clang_use_chrome_plugins = false;
>        blink_symbol_level = 0;
> -      enable_swiftshader = false;
> +      enable_swiftshader = true;

Good idea.

Done.
