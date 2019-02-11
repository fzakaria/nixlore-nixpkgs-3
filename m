From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson does not detect boost correctly
Date: Mon, 11 Feb 2019 02:35:54 +0000
Message-ID: <55409.c462206297@nixpkgs.nixlore.dev>
In-Reply-To: <55409@nixpkgs.nixlore.dev>
References: <55409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55409#issuecomment-462206297
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would report this issue on the meson tracker:

https://github.com/mesonbuild/meson/issues

Issue seems to come from here:

https://github.com/mesonbuild/meson/blob/1eb455f8696643b625b10a85551ff9fd28dd7d2a/mesonbuild/dependencies/boost.py#L304-L313
