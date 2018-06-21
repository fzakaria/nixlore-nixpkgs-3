From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 12:42:27 +0000
Message-ID: <42325.c399090105@nixpkgs.nixlore.dev>
In-Reply-To: <42325@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#issuecomment-399090105
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

two more things that worry me are these warnings:

```
(gnome-latex:26858): Gtk-WARNING **: 14:41:48.496: Locale not supported by C library.
	Using the fallback 'C' locale.

(gnome-latex:26858): dconf-WARNING **: 14:41:48.524: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

Any idea what that means?
