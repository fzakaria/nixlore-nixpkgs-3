From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Sun, 13 Aug 2017 01:29:58 +0000
Message-ID: <28221.c322015927@nixpkgs.nixlore.dev>
In-Reply-To: <28221@nixpkgs.nixlore.dev>
References: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221#issuecomment-322015927
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is easy to do via `init.el` instead:

``` elisp
(blink-cursor-mode -1)
(menu-bar-mode -1)
(toggle-scroll-bar -1)
(tool-bar-mode -1)
```

I don't think I had any particular reason for disabling these in xresources instead of init.el in the first place, therefore I'll close this eventually if no one has any ideas. 😮
