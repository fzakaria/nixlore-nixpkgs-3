From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Geany: Support for GTK2 and GTK3
Date: Tue, 15 Jan 2019 20:19:01 +0000
Message-ID: <53409.c454536266@nixpkgs.nixlore.dev>
In-Reply-To: <53409@nixpkgs.nixlore.dev>
References: <53409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53409#issuecomment-454536266
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to just switch to `gtk3`? Renaming `gtk2` to `gtk` doesn't magically add support for `gtk3`. In my mind, support means that we are building those variants and fixing them when needed. If you are willing to (co-)maintain `geany`, I don't see a problem why we can't build both `gtk2` and `gtk3` versions.

cc @frlan as geany maintainer
