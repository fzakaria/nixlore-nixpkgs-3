From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conda doesn't work ("relocation error: /usr/lib/libc.so")
Date: Sat, 19 Jan 2019 16:28:38 +0000
Message-ID: <48780.c455794304@nixpkgs.nixlore.dev>
In-Reply-To: <48780@nixpkgs.nixlore.dev>
References: <48780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48780#issuecomment-455794304
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ups.. a long time ago I tried trick a appimage into working by linking `ld-linux-x86-64.so.` into `/lib64`. Apparently I never cleaned that up ^^
