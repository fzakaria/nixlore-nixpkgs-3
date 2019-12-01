From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pango, pygtk: fixing up newer pango and pygtk
Date: Sun, 01 Dec 2019 23:42:05 +0000
Message-ID: <74282.c560175338@nixpkgs.nixlore.dev>
In-Reply-To: <74282@nixpkgs.nixlore.dev>
References: <74282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74282#issuecomment-560175338
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would wording like this work:

> Pango was upgraded to 1.44, which no longer uses freetype for font loading. This means that type1 and bitmap fonts are no longer supported in applications relying on Pango for font rendering (notably, GTK application).
 See `<link xlink:href="https://gitlab.gnome.org/GNOME/pango/issues/386">upstream issue</link>` for more information.
