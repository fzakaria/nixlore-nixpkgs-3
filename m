From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Wed, 28 Sep 2016 17:59:37 +0000
Message-ID: <16779.c250246803@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-250246803
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more testing, I pushed that work-around to master and 16.09, until we have a better solution (which might take very long to appear). Please, report cases not fixed by this.

Real wayland users might be forced to override it back and avoid using packages from older nixpkgs.
