From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebengine: fix on darwin
Date: Thu, 17 Jan 2019 09:49:18 +0000
Message-ID: <53848.rc248601155@nixpkgs.nixlore.dev>
In-Reply-To: <53848.rc248446760@nixpkgs.nixlore.dev>
References: <53848@nixpkgs.nixlore.dev> <53848.rc248446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848#discussion_r248601155
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.11/qtwebengine-darwin-sdk-10.10.patch b/pkgs/development/libraries/qt-5/5.11/qtwebengine-darwin-sdk-10.10.patch
> @@ -0,0 +1,160 @@
> [...]
> + // found in the LICENSE file.
> +--- a/src/3rdparty/chromium/net/ssl/ssl_platform_key_mac.cc
> ++++ b/src/3rdparty/chromium/net/ssl/ssl_platform_key_mac.cc
> +@@ -48,21 +48,6 @@ namespace net {
> + 
> + namespace {
> + 
> +-// TODO(davidben): Remove this when we switch to building to the 10.13

ok.
