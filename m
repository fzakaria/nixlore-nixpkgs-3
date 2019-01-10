From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Thu, 10 Jan 2019 22:49:44 +0000
Message-ID: <45662.c453286382@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-453286382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch does not really make much sense without context but I am guessing it does the same thing our `gobject-introspection.setupHook` does, maybe we could propagate that from `pygobject`.

For more information about the GNOME-related environment variables, see https://github.com/NixOS/nixpkgs/pull/43150
