From: "alex-giusi-tiri" <alex-giusi-tiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Thu, 09 Jan 2020 17:13:00 +0000
Message-ID: <54278.c572661122@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-572661122
X-GitHub-Login: alex-giusi-tiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue on NixOS 19.09.1806.b047b7315d8c9bee05e3b2d7daf0a357099180fa (Loris) x86_64, like described before: [comment](https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-468716801).
Unsetting `unset GIO_EXTRA_MODULES GDK_PIXBUF_MODULE_FILE GI_TYPELIB_PATH` does not seem to have an effect for 19.03, 19.09.
I ran this in my terminal; is that the intended place? Should it be applied when compiling mate-terminal, for e.g?
Thanks!
