From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatpak: Marker (markdown editor) does not start up
Date: Sat, 05 Jan 2019 16:55:09 +0000
Message-ID: <53441.c451671331@nixpkgs.nixlore.dev>
In-Reply-To: <53441@nixpkgs.nixlore.dev>
References: <53441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53441#issuecomment-451671331
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the version of flatpak and what channel did you install it from? It is quite weird, looks like `GDK_PIXBUF_FILE` environment variable is leaking to the container.
