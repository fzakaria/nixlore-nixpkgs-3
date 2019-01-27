From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3-x11: fix build
Date: Sun, 27 Jan 2019 13:32:27 +0000
Message-ID: <54615.c457918181@nixpkgs.nixlore.dev>
In-Reply-To: <54615@nixpkgs.nixlore.dev>
References: <54615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54615#issuecomment-457918181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a similar patch for

- gtk2 https://gitlab.gnome.org/GNOME/gtk/blob/gtk-2-24/gdk/x11/gdkapplaunchcontext-x11.c#L29
- pygobject2 https://gitlab.gnome.org/GNOME/pygobject/blob/pygobject-2-18/gio/unix.override
