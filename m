From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using zsh shell for root:zsh compinit: insecure files, run compaudit for list
Date: Sun, 01 Jul 2018 14:44:18 +0000
Message-ID: <39189.c401611299@nixpkgs.nixlore.dev>
In-Reply-To: <39189@nixpkgs.nixlore.dev>
References: <39189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39189#issuecomment-401611299
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closing this as it's more a nixops problem. It should mount the store in a way that maps the correct permissions (I made some modifications to libvirt config to not run everything as root, and it appears these modifications are the source of the problem while they shouldn't be).
