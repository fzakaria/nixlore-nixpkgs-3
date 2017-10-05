From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-5.4.2 eats unterminated line in command output
Date: Thu, 05 Oct 2017 10:38:03 +0000
Message-ID: <30121.c334427416@nixpkgs.nixlore.dev>
In-Reply-To: <30121@nixpkgs.nixlore.dev>
References: <30121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30121#issuecomment-334427416
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: ignore the following, it's just because the default prompt is on  a single line

Wait, it might be our zshrc?
I exaplain:
zsh prompt: run zsh (uses zshrc) -> echo -n "hi" -> nothing
zsh prompt: run zsh -f -d ( no zshrc) -> echo -n "hi" -> hi%
