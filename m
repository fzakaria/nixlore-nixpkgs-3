From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: fix setup hook
Date: Sun, 01 Dec 2019 15:02:34 +0000
Message-ID: <74785.c560118357@nixpkgs.nixlore.dev>
In-Reply-To: <74785@nixpkgs.nixlore.dev>
References: <74785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74785#issuecomment-560118357
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adwaita builds and naturally `GDK_PIXBUF_MODULE_FILE` points to the correct `librsvg` `loaders.cache` :+1:
