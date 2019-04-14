From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.4.0 -> 2.4.1
Date: Sun, 14 Apr 2019 20:13:56 +0000
Message-ID: <59511.c483054172@nixpkgs.nixlore.dev>
In-Reply-To: <59511@nixpkgs.nixlore.dev>
References: <59511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59511#issuecomment-483054172
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to build and run this on NixOS, but have not tried KeeShare (nor OSX).

KeeShare was already being built, I've just moved it to optional to match what KeePassXC's cmake setup supports. There was a bug in the 2.4.0 release that prevented building without this enabled.
