From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.bit32: Tiny patch to fix a LuaJIT-incompatible declaration
Date: Mon, 24 Jun 2019 12:02:36 +0000
Message-ID: <63569.c504980186@nixpkgs.nixlore.dev>
In-Reply-To: <63569@nixpkgs.nixlore.dev>
References: <63569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63569#issuecomment-504980186
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat also please note, the semantics of LuaJIT's `bit`/BitOP module are not *quite* the same as PUC Lua's `bit32`, unfortunately, so they're not always interchangeable (FWIR some of the overflow behaviour is different).
