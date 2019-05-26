From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.13.3 -> 0.14.0
Date: Sun, 26 May 2019 18:10:06 +0000
Message-ID: <62095.rc287608673@nixpkgs.nixlore.dev>
In-Reply-To: <62095.patch.567defecde2b@nixpkgs.nixlore.dev>
References: <62095@nixpkgs.nixlore.dev> <62095.patch.567defecde2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62095#discussion_r287608673
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -67,18 +67,6 @@ buildPythonApplication rec {
>        libstartup_notification = "${libstartup_notification}/lib/libstartup-notification-1.so";
>      })
>    ] ++ stdenv.lib.optionals stdenv.isDarwin [
> -    (fetchpatch {

See https://github.com/NixOS/nixpkgs/pull/61369
