From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PATH is incorrect when running fish in a nix-shell
Date: Sat, 25 Mar 2017 11:31:47 +0000
Message-ID: <18946.c289206274@nixpkgs.nixlore.dev>
In-Reply-To: <18946@nixpkgs.nixlore.dev>
References: <18946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18946#issuecomment-289206274
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [did a thing](https://github.com/NixOS/nixpkgs/pull/24314), you guys! Let me know what you think.

I fixed redundant sourcing (both partial and for the whole file) and got it to work so that it can detect when another shell, like bash or zsh, has already done the basic Nix initialization. :-)
