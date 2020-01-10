From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 10 Jan 2020 06:40:45 +0000
Message-ID: <54278.c572896184@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-572896184
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alex-giusi-tiri If you unset `GDK_PIXBUF_MODULE_FILE` then you are most likely experiencing a different bug and I suggest opening a new issue including logs and a backtrace (`coredumpctl gdb` and then `bt full`).
