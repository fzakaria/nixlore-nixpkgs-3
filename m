From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 5.0.85 -> 5.0.87
Date: Mon, 01 Jun 2020 17:06:40 +0000
Message-ID: <89047.r422023312@nixpkgs.nixlore.dev>
In-Reply-To: <89047@nixpkgs.nixlore.dev>
References: <89047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89047#pullrequestreview-422023312
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with ``nixpkgs-review pr 89047``. Opens zotero. Shell has following log. Approving despite b/c it appears to launch and run fine. Not thoroughly tested.
```
(zotero:19081): Gtk-WARNING **: 13:04:50.147: Locale not supported by C library.
        Using the fallback 'C' locale.
Gtk-Message: 13:04:50.172: Failed to load module "canberra-gtk-module"
Gtk-Message: 13:04:50.173: Failed to load module "canberra-gtk-module"
dpkg-query: no packages found matching openoffice\.org-writer
ii  libreoffice-writer 1:6.0.7-0ubuntu0.18.04.10 amd64        office productivity suite -- word processor
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
