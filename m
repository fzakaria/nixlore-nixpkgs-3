From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Fri, 01 May 2020 06:14:04 +0000
Message-ID: <73957.c622265168@nixpkgs.nixlore.dev>
In-Reply-To: <73957@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#issuecomment-622265168
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was working for me now:

```
$ nix-shell -p emacsPackages.emacspeak --run "emacspeak"
```

I heard espeak reading out emacs.
