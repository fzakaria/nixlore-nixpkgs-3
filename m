From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Tue, 26 Mar 2019 16:10:35 +0000
Message-ID: <57027.rc269189036@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc269159793@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc269159793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r269189036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gpaste/fix-paths.patch b/pkgs/desktops/gnome-3/misc/gpaste/fix-paths.patch
> @@ -1,6 +1,6 @@
>  --- a/src/gnome-shell/extension.js

Done. Needed to use unref because autoptr is not available: https://gitlab.gnome.org/GNOME/glib/merge_requests/749
