From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: init at 0.46.3
Date: Sat, 16 May 2020 16:47:14 +0000
Message-ID: <77438.r413091120@nixpkgs.nixlore.dev>
In-Reply-To: <77438@nixpkgs.nixlore.dev>
References: <77438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77438#pullrequestreview-413091120
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey with KDE I had the following error when opening a file, which led to a crash of the application:
`(Portfolio Performance:25632): GLib-GIO-ERROR **:  No GSettings schemas are installed on the system
`
With the suggested changes the application ran without problems except for some warnings like:
```
(Portfolio Performance:26694): dconf-WARNING **:  failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Portfolio Performance:26694): Gtk-WARNING **: Negative content height -7 (allocation 3, extents 5x5) while allocating gadget (node scrollbar, owner GtkScrollbar)

(Portfolio Performance:26694): Gtk-CRITICAL **:  gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkScrollbar

```
