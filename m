From: "Pamelloes" <Pamelloes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.4 is broken in Darwin Pure-Stdenv
Date: Sun, 20 Sep 2015 19:08:06 +0000
Message-ID: <9952.c141821641@nixpkgs.nixlore.dev>
In-Reply-To: <9952@nixpkgs.nixlore.dev>
References: <9952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9952#issuecomment-141821641
X-GitHub-Login: Pamelloes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked with @datakurre on IRC and they made [this](https://github.com/datakurre/nixpkgs/commit/c07bc3f633bc5ec1b811e09d9532d5d9ea66253c) commit which allows python3.4 to build in pure darwin. I'm unclear as to whether or not the fix will break builds on other systems. If the patch holds up, it should probably be merged into mater. :)
