From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11idle: init at unstable-2017-07-01
Date: Mon, 03 Jul 2017 06:38:13 +0000
Message-ID: <27062.rc125217807@nixpkgs.nixlore.dev>
In-Reply-To: <27062.patch.a40e8f5f3ac8@nixpkgs.nixlore.dev>
References: <27062@nixpkgs.nixlore.dev> <27062.patch.a40e8f5f3ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27062#discussion_r125217807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +      buildInputs = [ xlibs.libXScrnSaver xlibs.libX11 ];
> +      meta = {
> +           description = "Compute consecutive idle time for current X11 session with millisecond resolution";
> +           longDescription = ''
> +             Idle time passes when the user does not act, i.e. when the user doesn't move the mouse or use the keyboard.
> +           '';
> +           homepage = "http://orgmode.org/";
> +           license = stdenv.lib.licenses.free;

license is gpl3.
