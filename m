From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macvim fails to install
Date: Sun, 17 Nov 2019 22:54:07 +0000
Message-ID: <73514.c554797195@nixpkgs.nixlore.dev>
In-Reply-To: <73514@nixpkgs.nixlore.dev>
References: <73514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73514#issuecomment-554797195
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, it builds on my 10.14.6 machine, I wonder what the difference is. Also looking through the build output right now I see `-headerpad_max_install_names` on the link command for MacVim.

@jinwoo Did you customize macvim, or just build it as-is?
