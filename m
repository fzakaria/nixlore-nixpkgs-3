From: "lxp" <lxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opensnitch_ebpf
Date: Sun, 27 Dec 2026 13:29:40 +0000
Message-ID: <608005.c8121468147@nixpkgs.nixlore.dev>
In-Reply-To: <608005@nixpkgs.nixlore.dev>
References: <608005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608005#issuecomment-8121468147
X-GitHub-Login: lxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream issue with LLVM 23.x: https://github.com/evilsocket/opensnitch/issues/1686
