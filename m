From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Fri, 28 Aug 2020 19:29:27 +0000
Message-ID: <58962.c683104562@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-683104562
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/bin/xterm` is always wrong on NixOS. It should be replaced to `xterm` (or `/usr/bin/env xterm` or something along these lines, but it looks like `xterm` just works), with a patch or with substituteInPlace.
