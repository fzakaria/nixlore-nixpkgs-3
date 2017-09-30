From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Sat, 30 Sep 2017 16:10:56 +0000
Message-ID: <29955.c333318539@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-333318539
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dèja Dup requires Vala bindings for `gnome_online_accounts`. Try adding `vala` to its `nativeBuildInputs`.

Also `meson pkgconfig vala gettext intltool itstool help2man wrapGAppsHook appstream-glib desktop_file_utils ninja` should be moved to `nativeBuildInputs`.
