From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: moving some package to the luarocks whitelist
Date: Tue, 12 Feb 2019 07:56:59 +0000
Message-ID: <55305.c462654642@nixpkgs.nixlore.dev>
In-Reply-To: <55305@nixpkgs.nixlore.dev>
References: <55305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55305#issuecomment-462654642
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build luaPackages.basexx luaPackages.mpack luaPackages.lgi neovim

Aarch64 failure seems to be ENOSPC while building LLVM for Mesa for `lgi`
