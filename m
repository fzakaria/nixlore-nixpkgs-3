From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix gobject-introspection, and package gnome-builder and dependencies
Date: Sun, 29 Jul 2018 10:24:02 +0000
Message-ID: <44187.c408666715@nixpkgs.nixlore.dev>
In-Reply-To: <44187@nixpkgs.nixlore.dev>
References: <44187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44187#issuecomment-408666715
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, some packages depend on that patch. For example `gnome3.gnome-bluetooth` fails with `g-ir-scanner: error: no such option: --fallback-library-path`.
