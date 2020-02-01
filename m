From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcowsay: Init at 1.5
Date: Sat, 01 Feb 2020 20:57:18 +0000
Message-ID: <79024.c581068533@nixpkgs.nixlore.dev>
In-Reply-To: <79024@nixpkgs.nixlore.dev>
References: <79024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79024#issuecomment-581068533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking. [`GdkDrawable`](https://developer.gnome.org/gdk2/2.24/gdk2-Drawing-Primitives.html) has been deprecated [9 years ago](https://gitlab.gnome.org/GNOME/gtk/commit/3d506df2344e7499fbe3946683647ea53f871b1b), cairo should probably be used instead.

Using GTK 2 is fine for now, opening an issue upstream about porting it to GTK 3/cairo/pango would be nice.
