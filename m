From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macvim fails to install
Date: Sun, 17 Nov 2019 22:58:29 +0000
Message-ID: <73514.c554797607@nixpkgs.nixlore.dev>
In-Reply-To: <73514@nixpkgs.nixlore.dev>
References: <73514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73514#issuecomment-554797607
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the link command for the `Vim` binary doesn't include `-headerpad_max_install_names`, just the one for `MacVim`.
