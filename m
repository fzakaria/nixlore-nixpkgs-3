From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr/pgmspace.h: No such file or directory
Date: Mon, 09 Oct 2017 21:28:44 +0000
Message-ID: <30249.c335295770@nixpkgs.nixlore.dev>
In-Reply-To: <30249@nixpkgs.nixlore.dev>
References: <30249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30249#issuecomment-335295770
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running  `nix-shell` in the qmk_firmware directory, I recently added a shell.nix to make the build work.
