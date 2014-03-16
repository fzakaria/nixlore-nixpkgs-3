From: "nexxTM" <nexxTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-newuser-install Does Not Find rm
Date: Sun, 16 Mar 2014 03:32:33 +0000
Message-ID: <1968.c37747743@nixpkgs.nixlore.dev>
In-Reply-To: <1968@nixpkgs.nixlore.dev>
References: <1968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1968#issuecomment-37747743
X-GitHub-Login: nexxTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only set the `defaultUserShell`. Adding `programs.zsh.enable = true;` fixed it.
