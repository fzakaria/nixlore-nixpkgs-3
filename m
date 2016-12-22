From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Create libtinfo symlink
Date: Thu, 22 Dec 2016 10:24:23 +0000
Message-ID: <21350.c268770028@nixpkgs.nixlore.dev>
In-Reply-To: <21350@nixpkgs.nixlore.dev>
References: <21350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21350#issuecomment-268770028
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't rebuild stdenv but it causes ~~10k job rebuilds just on x86_64-linux, which feels large enough to me.
