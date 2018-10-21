From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: gio, gvfs-open and gnome-open are all absent
Date: Sun, 21 Oct 2018 17:37:48 +0000
Message-ID: <48677.c431688219@nixpkgs.nixlore.dev>
In-Reply-To: <48677@nixpkgs.nixlore.dev>
References: <48677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48677#issuecomment-431688219
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib.bin` does add `gio` to PATH. Adding to my system closure would fix the problem.

Leaving the issue open for discussion.
