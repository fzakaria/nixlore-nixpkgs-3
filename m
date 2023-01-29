From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radare2 with Ghidra
Date: Sun, 29 Jan 2023 10:12:58 +0000
Message-ID: <86448.c1407620725@nixpkgs.nixlore.dev>
In-Reply-To: <86448@nixpkgs.nixlore.dev>
References: <86448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86448#issuecomment-1407620725
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally `radare2` would accept environment variables to load plugins from.

radare2 already accepts `R2_LIBR_PLUGINS` but that is just one path

feature request for multiple paths in https://github.com/radareorg/radare2/issues/21300
