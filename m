From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 20:12:14 +0000
Message-ID: <79416.rc376811575@nixpkgs.nixlore.dev>
In-Reply-To: <79416.patch.ea06e0055e94@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.patch.ea06e0055e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376811575
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-testing/default.nix b/pkgs/development/libraries/glib-testing/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    tests = {
> +      installedTests = nixosTests.installed-tests.glib-testing;
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Test library providing test harnesses and mock classes complementing the classes provided by GLib";
> +    homepage = "https://gitlab.freedesktop.org/pwithnall/libglib-testing";

I can't actually view this url, and it's moved here https://gitlab.gnome.org/pwithnall/libglib-testing
