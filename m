From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Thu, 16 Jan 2020 07:54:40 +0000
Message-ID: <77800.c575028621@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-575028621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't investigated GC64 details, but it's like preparing for [this upstream change](https://github.com/LuaJIT/LuaJIT/commit/bd00094c3b50).

- - -

Well, I'm a bit doubtful about releases happening from that repo anymore, but that doesn't seem important for this PR... which leads me to: I've been considering adding a package for [a fork](https://github.com/moonjit/moonjit) into nixpkgs and I have been testing it a bit locally for quite some time, but altogether it feels like we'd be adding a bit too many variants there, especially if we wanted to add `lua*Packages` variants (those are four currently).
