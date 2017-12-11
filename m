From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: Use devtmpfs, not static device nodes
Date: Mon, 11 Dec 2017 18:08:56 +0000
Message-ID: <32390.c350808185@nixpkgs.nixlore.dev>
In-Reply-To: <32390@nixpkgs.nixlore.dev>
References: <32390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32390#issuecomment-350808185
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't think of much else, no. The only reason I can think of for not doing it is that it could expose more impurities than the minimal set of device nodes we normally expose. Probably not a big deal though.
