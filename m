From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 11:57:32 +0000
Message-ID: <5819.c70405363@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70405363
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c, It's quite simple to reduce the number of lines needed to describe that job by writing some kind of `oneShot` function. If someone would submit a helper function to easily generate one-shot jobs `rc.local`-style, then that PR would most likely be accepted without batting an eye. The notion, however, that NixOS encourages hidden global state by executing some `/etc/rc.local` script that's not controlled by NixOS itself makes people uneasy.
