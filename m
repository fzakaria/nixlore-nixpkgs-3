From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh does not source set-environment when run as a non-login shell
Date: Sun, 02 Dec 2018 15:41:50 +0000
Message-ID: <20548.c443517027@nixpkgs.nixlore.dev>
In-Reply-To: <20548@nixpkgs.nixlore.dev>
References: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548#issuecomment-443517027
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this problem. Another option would be to patch zsh to look at `/nix/store/..../etc/zshenv` instead or something.
