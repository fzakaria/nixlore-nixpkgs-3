From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Sat, 06 Jul 2019 04:04:52 +0000
Message-ID: <63108.c508895100@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-508895100
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat OK, no, I was confused. It definitely has Lua lib files, and no shared library objects. The variables *are* only set if the package creates the respective `$out/{lib,share}/lua/${lua.luaversion}/` directory, I was just looking at the wrong damn package >.>.
