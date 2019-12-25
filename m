From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mate DE cannot list themes
Date: Wed, 25 Dec 2019 17:22:06 +0000
Message-ID: <75445.c568917538@nixpkgs.nixlore.dev>
In-Reply-To: <75445@nixpkgs.nixlore.dev>
References: <75445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75445#issuecomment-568917538
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`gtk_rc_get_theme_dir`]( https://gitlab.gnome.org/GNOME/gtk/blob/gtk-3-24/gtk/deprecated/gtkrc.c#L805) uses the environment variable `GTK_DATA_PREFIX`, if it is defined.

Does it used to be defined in some NixOS module, and has that changed?
