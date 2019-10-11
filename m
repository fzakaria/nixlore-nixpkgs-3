From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU segfault when a test VM is interactively started
Date: Fri, 11 Oct 2019 16:33:11 +0000
Message-ID: <69158.c541134905@nixpkgs.nixlore.dev>
In-Reply-To: <69158@nixpkgs.nixlore.dev>
References: <69158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69158#issuecomment-541134905
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it works well when I `unset GDK_PIXBUF_MODULE_FILE`.
It seems to be the same kind of issue than https://github.com/NixOS/nixpkgs/issues/54278.
