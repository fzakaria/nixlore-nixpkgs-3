From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-enable some SysRq-s disabled by pulling in systemd defaults
Date: Sun, 29 Mar 2020 19:43:43 +0000
Message-ID: <83694.c605689103@nixpkgs.nixlore.dev>
In-Reply-To: <83694@nixpkgs.nixlore.dev>
References: <83694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83694#issuecomment-605689103
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `v` drop to VTY one looks promising though - or am I missing something?

Edit: how do all the other commands fit into the bitflagging stuff? I'm about to go check what `v` actually does but on a cursory look it seems like it would only be enabled with 0x1 == everything.

Edit2: Ok I don't know what exactly is going on, but indeed `v` only takes me back to the TTY showing the output of X11, until I sysrq `r` I remain without keyboard control.
