From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen: dom0 boots with Linux 4.9 but not with 4.14
Date: Wed, 07 Mar 2018 20:58:33 +0000
Message-ID: <36398.c371282363@nixpkgs.nixlore.dev>
In-Reply-To: <36398@nixpkgs.nixlore.dev>
References: <36398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36398#issuecomment-371282363
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea. I would try booting it with a serial tty output (qemu can print it directly to stdout) and loud kernel debug. Maybe that would help.
