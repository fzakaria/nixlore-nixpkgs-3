From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: Fix "libocsync.so.0 not found" error
Date: Mon, 23 May 2016 10:26:19 +0000
Message-ID: <15406.c220943518@nixpkgs.nixlore.dev>
In-Reply-To: <15406@nixpkgs.nixlore.dev>
References: <15406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15406#issuecomment-220943518
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like @qknight commited that commented section. and i would too expect cmake hook to do it by itself.

i guess we can merge this until we figure out what cmake hook does, right @qknight ?
