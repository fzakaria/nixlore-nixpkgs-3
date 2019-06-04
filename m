From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 13:51:00 +0000
Message-ID: <62608.rc290306049@nixpkgs.nixlore.dev>
In-Reply-To: <62608.rc290303209@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.rc290303209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r290306049
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -34,7 +27,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      wayland libxkbcommon pcre json_c dbus libevdev
>      pango cairo libinput libcap pam gdk_pixbuf
> -    wlroots wayland-protocols
> +    wlroots wayland-protocols swaybg makeWrapper

No, because it used in making the wrapper.
