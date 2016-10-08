From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: Fix oh-my-zsh's loading of ~/.oh-my-zsh
Date: Sat, 08 Oct 2016 00:29:20 +0000
Message-ID: <19342.c252389895@nixpkgs.nixlore.dev>
In-Reply-To: <19342@nixpkgs.nixlore.dev>
References: <19342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19342#issuecomment-252389895
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you reliably find the latest one?

I have this right now but it is an ugly hack:
`export ZSH=$(ls -d /nix/store/*oh-my-zsh-git* -t | grep -v '.*drv' | head -1)/share/oh-my-zsh/`
