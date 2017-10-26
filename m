From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: do not override INSTALL_INC
Date: Thu, 26 Oct 2017 01:50:15 +0000
Message-ID: <30808.c339525749@nixpkgs.nixlore.dev>
In-Reply-To: <30808@nixpkgs.nixlore.dev>
References: <30808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30808#issuecomment-339525749
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This changes tries to recompile everything that could possible be bundled with `luajit`. Many of those packages already failed before this change so I am not able to guarantee that everything does still compile/execute.

The lua packages that do not currently work with luajit are luaexpat, luazip, cjson and mpack. All the rest work last time I checked.
