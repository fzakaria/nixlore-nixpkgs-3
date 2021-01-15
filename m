From: "yqmmm" <yqmmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Loading zsh-prezto directly from the nix store detrimentally impacts shell initialisation speed
Date: Fri, 15 Jan 2021 06:07:23 +0000
Message-ID: <88217.c760673796@nixpkgs.nixlore.dev>
In-Reply-To: <88217@nixpkgs.nixlore.dev>
References: <88217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88217#issuecomment-760673796
X-GitHub-Login: yqmmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you should use nix configuration options like `programs.zsh.interactiveShellInit`, which got interpreted into `/etc/zshrc` when building the NixOS.
