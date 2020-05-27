From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes with scripts using luasocket
Date: Wed, 27 May 2020 14:45:47 +0000
Message-ID: <88584.c634711042@nixpkgs.nixlore.dev>
In-Reply-To: <88584@nixpkgs.nixlore.dev>
References: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584#issuecomment-634711042
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought in reporting it to upstream, but it seems only nixpkgs' mpv is affected. I tested this in Debian Buster, Xubuntu 20.04 and Arch Linux. All of them use libsamba and show the [script] bind successful message, so I suspect the problem is in nixpkgs itself and not in the upstream version.

Maybe when calling the binaries the link resolution is solved in a certain order while the ordering in NixOS is not always the same.
