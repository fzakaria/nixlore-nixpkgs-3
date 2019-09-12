From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: configuration ignored with emacs26
Date: Thu, 12 Sep 2019 08:51:35 +0000
Message-ID: <68350.c530730895@nixpkgs.nixlore.dev>
In-Reply-To: <68350@nixpkgs.nixlore.dev>
References: <68350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68350#issuecomment-530730895
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
readlink -f $(which emacs)
/nix/store/5wky2m62qx623s9qwm7rv8bj5943z7lw-emacs-26.3/bin/emacs-26.3
```

Anyway I did more digging since you confirmed that this works for you and it turned yout that clearing all the compiled files and recompiling the plugins worked. So this was not even nixos related - closing.
