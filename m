From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Sun, 23 Sep 2018 21:56:50 +0000
Message-ID: <47067.c423851006@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-423851006
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KoviRobi , here is my build log: https://gist.github.com/bbarker/a875119308731ca8d13cf59a132fc09e - still not sure what is causing the ELF issue as the only gcc in my container comes from Nix. But it looks like the issue with missing graphical binaries may be related to X11 includes.
