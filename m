From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] init: create /dev/root in stage 2 too
Date: Mon, 19 Feb 2018 06:09:50 +0000
Message-ID: <33067.c366597032@nixpkgs.nixlore.dev>
In-Reply-To: <33067@nixpkgs.nixlore.dev>
References: <33067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33067#issuecomment-366597032
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love to have some feedback on this. The only drawback I see is the loss of some logging  if /proc/cmdline was correctly mounted and boot.debugtrace set. It can be solved by duplicating the boot.debutrace but I thought the extra complexity was not worth it.
