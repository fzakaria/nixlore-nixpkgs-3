From: "yellowgh0st" <yellowgh0st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-xfce-icon-theme: init at 2017-11-28
Date: Sun, 17 Dec 2017 10:31:08 +0000
Message-ID: <32745.c352245819@nixpkgs.nixlore.dev>
In-Reply-To: <32745@nixpkgs.nixlore.dev>
References: <32745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32745#issuecomment-352245819
X-GitHub-Login: yellowgh0st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's problem just with XFCE environment not relative to icon theme.
This is what I use.
```
 environment.variables = {
    GDK_PIXBUF_MODULE_FILE = "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache";
 };
```
