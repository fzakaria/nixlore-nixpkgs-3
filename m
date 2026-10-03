From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raddebugger: init at v0.9.30-alpha
Date: Sat, 03 Oct 2026 18:24:02 +0000
Message-ID: <555219.c5972142530@nixpkgs.nixlore.dev>
In-Reply-To: <555219@nixpkgs.nixlore.dev>
References: <555219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555219#issuecomment-5972142530
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003182402.HU3mLuKljb5mLmqCRrnpVo_iut2EDSIgwNao53MkayE@z>

The github release includes `raddbg_markup.h` (for better integration) and `raddbg_readme.md` (documentation). Maybe we should include these in the package? Perhaps in their own outputs (`dev` and `doc`)?

We can access the former in `$src/lib_raddbg_markup/raddbg_markup.h` and the latter in `build/raddbg_readme.md`.

The [AUR package](https://aur.archlinux.org/packages/raddebugger) does include them.
