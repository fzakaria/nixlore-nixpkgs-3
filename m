From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: Fix oh-my-zsh's loading of ~/.oh-my-zsh
Date: Sat, 08 Oct 2016 13:53:07 +0000
Message-ID: <19342.c252425696@nixpkgs.nixlore.dev>
In-Reply-To: <19342@nixpkgs.nixlore.dev>
References: <19342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19342#issuecomment-252425696
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR @grahamc!  The line setting `ZSH` probably moved since I stole the old `sed` code from somewhere.  The new replace command is definitely much better!
