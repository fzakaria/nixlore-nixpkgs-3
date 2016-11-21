From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh does not source set-environment when run as a non-login shell
Date: Mon, 21 Nov 2016 15:17:06 +0000
Message-ID: <20548.c261965667@nixpkgs.nixlore.dev>
In-Reply-To: <20548@nixpkgs.nixlore.dev>
References: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548#issuecomment-261965667
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if the system is build with `programs.zsh.enable = true` in /etc/nixos/configuration.nix?
