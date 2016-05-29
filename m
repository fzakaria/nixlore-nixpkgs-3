From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to enable syntax highlighting as non-root user
Date: Sun, 29 May 2016 15:13:37 +0000
Message-ID: <15805.c222365727@nixpkgs.nixlore.dev>
In-Reply-To: <15805@nixpkgs.nixlore.dev>
References: <15805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15805#issuecomment-222365727
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know which version that is. I tried removing the "M", but still git doesn't recognize that commit.

I tried it on latest master branch (8d1fec55f68ffb20a4f1cf96cf444160236542db):

```
$ nix-build -A neovim && ./result/bin/nvim README.md   # open nixpkgs README file
```

Then I type `:syntax on`. I see syntax highlight appear, but no error message.

(Btw, my neovim is unconfigured, I have nothing in ~/.config/nvim.)
