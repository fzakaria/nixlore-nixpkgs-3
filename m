From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleitk: init at 1.1.0 (note this only builds the C++ libs, not the Python/Lua/... bindings)
Date: Mon, 17 Jul 2017 20:25:05 +0000
Message-ID: <27451.c315872184@nixpkgs.nixlore.dev>
In-Reply-To: <27451@nixpkgs.nixlore.dev>
References: <27451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27451#issuecomment-315872184
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't think there's any way to build just the bindings separately from the main build, which is annoying since I don't want to build separate versions of this package for all Python, Lua, etc., package sets.  Thoughts/relevant example packages in the Nix tree?
