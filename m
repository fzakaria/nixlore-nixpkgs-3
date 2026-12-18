From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: installation fails with '.../share/applications/nvim.desktop': No such file or directory
Date: Fri, 18 Dec 2026 20:38:20 +0000
Message-ID: <603517.c7852697372@nixpkgs.nixlore.dev>
In-Reply-To: <603517@nixpkgs.nixlore.dev>
References: <603517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603517#issuecomment-7852697372
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @PerchunPak. I assume this also applies to neovim configured outside of Home Manager on 26.05, e.g. via the standard NixOS option `programs.neovim`.

I have this issue on one system where I'm using Home Manager, and also on another system where it's configured at NixOS level.

I guess the fix would be to update the NixOS system to unstable.
