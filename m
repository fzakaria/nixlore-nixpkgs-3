From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Mon, 23 Mar 2020 17:21:17 +0000
Message-ID: <81079.rc396622177@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc396492214@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc396492214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r396622177
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch b/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch
> @@ -0,0 +1,58 @@
> [...]
> +@@ -127,6 +126,7 @@ function get_files_in_dir(path) {
> + }
> + 
> + function get_unichar(keyval) {
> ++    const Clutter = imports.gi.Clutter;
> +     let ch = Clutter.keysym_to_unicode(keyval);
> + 
> +     if (ch) {

Oh, I see, just temporary till merging.
Ok, I'll work on that!
