From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix handling of submodules with spaces
Date: Fri, 04 May 2018 15:18:06 +0000
Message-ID: <39957.c386634015@nixpkgs.nixlore.dev>
In-Reply-To: <39957@nixpkgs.nixlore.dev>
References: <39957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39957#issuecomment-386634015
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the case raised by @adisbladis when a module name has two or more consecutive spaces.
