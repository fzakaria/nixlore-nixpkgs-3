From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] neovim: 0.2.1 -> 0.2.2
Date: Mon, 11 Dec 2017 10:00:15 +0000
Message-ID: <32509.c350676575@nixpkgs.nixlore.dev>
In-Reply-To: <32509@nixpkgs.nixlore.dev>
References: <32509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32509#issuecomment-350676575
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am preparing a neovim wrapper (to prevent useless rebuilds) and while doing so I noticed the withPython3 instead of withRuby here: 
https://github.com/toogley/nixpkgs/blob/f7f940cf7156994d30bdb97582dd48bd1a9dffc8/pkgs/applications/editors/neovim/default.nix#L146
Could you fix it too as well please ?
