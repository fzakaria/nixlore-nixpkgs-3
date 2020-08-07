From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-5.4.2 eats unterminated line in command output
Date: Fri, 07 Aug 2020 08:19:13 +0000
Message-ID: <30121.c670395000@nixpkgs.nixlore.dev>
In-Reply-To: <30121@nixpkgs.nixlore.dev>
References: <30121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30121#issuecomment-670395000
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 looks like this should also be updated on darwin-nix, actually if one uses oh-my-zsh with themes like agnoster, setting `promptInit` to empty is better, otherwise one can see CWD on left and the right side of the terminal.
