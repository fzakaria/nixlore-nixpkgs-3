From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to enable syntax highlighting as non-root user
Date: Sun, 02 Oct 2016 12:25:55 +0000
Message-ID: <15805.c250968806@nixpkgs.nixlore.dev>
In-Reply-To: <15805@nixpkgs.nixlore.dev>
References: <15805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15805#issuecomment-250968806
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that at least some fixes were merged into the upstream neovim. The problem seems to be gone on nixos as well, although my `XDG_DATA_DIRS` is now very short (perhaps there was some reorganization of how that's handled as well).
