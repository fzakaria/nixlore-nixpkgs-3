From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A per-user configuration.nix
Date: Sun, 13 Nov 2016 18:42:56 +0000
Message-ID: <3990.c260203713@nixpkgs.nixlore.dev>
In-Reply-To: <3990@nixpkgs.nixlore.dev>
References: <3990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3990#issuecomment-260203713
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could e.g. add code conditioned on `$USER` into the system bashrc or similar approaches, but IMHO it's typically more practical to have such things in per-user dotfiles and have some solution for managing those (e.g. some version control system).
