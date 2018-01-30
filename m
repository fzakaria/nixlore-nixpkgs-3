From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-zsh-completions only works when installed in the profile
Date: Tue, 30 Jan 2018 16:55:09 +0000
Message-ID: <34333.c361659037@nixpkgs.nixlore.dev>
In-Reply-To: <34333@nixpkgs.nixlore.dev>
References: <34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34333#issuecomment-361659037
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check if eg.  `/run/current-system/sw/share/zsh/site-functions/_nix` exists. I'm guessing you've installed zsh via `programs.zsh.enable`?
