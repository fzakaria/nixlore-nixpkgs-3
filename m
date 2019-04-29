From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh HISTFILE is exported when it should not be
Date: Mon, 29 Apr 2019 02:47:37 +0000
Message-ID: <60355.c487439452@nixpkgs.nixlore.dev>
In-Reply-To: <60355@nixpkgs.nixlore.dev>
References: <60355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60355#issuecomment-487439452
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kept observing an exported `HISTFILE` because it was still exported in the parent process. Killed tmuxes, logged out, and it's fine now.
