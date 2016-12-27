From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-gtk: 0.6.3 -> 0.9.2.3
Date: Tue, 27 Dec 2016 20:58:35 +0000
Message-ID: <21446.c269381819@nixpkgs.nixlore.dev>
In-Reply-To: <21446@nixpkgs.nixlore.dev>
References: <21446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21446#issuecomment-269381819
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made some changes there, so I would welcome any review, particularly coming from maintainers of Python+GTK packages.

I would like comments most for:

* `(pkgs.librsvg.override rec { withGTK = true; })`
* placing a wrapper which sets `GDK_PIXBUF_MODULE_FILE` and `GI_TYPELIB_PATH`
