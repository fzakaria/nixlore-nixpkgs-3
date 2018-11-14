From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Wed, 14 Nov 2018 13:56:42 +0000
Message-ID: <30582.c438670060@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-438670060
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LD_DEBUG=libs result/bin/runescape-launcher &> debug.log` give the debug.log: https://gist.github.com/fusion809/9b81f6c4f21d6a1f2b04d696530660b2, while `strace -o strace.log result/bin/runescape-launcher` gives the log: https://gist.github.com/c0b1c977bb8a4bd122c49a4d005cb6c0.
