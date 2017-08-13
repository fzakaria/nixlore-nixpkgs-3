From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Sun, 13 Aug 2017 04:17:00 +0000
Message-ID: <28221.c322020877@nixpkgs.nixlore.dev>
In-Reply-To: <28221@nixpkgs.nixlore.dev>
References: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221#issuecomment-322020877
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes I remember, thank you @matthewbauer.

`xrdb -query` gives:

```
emacs.cursorBlink:      off
emacs.menuBar:  off
emacs.toolBar:  off
emacs.verticalScrollBars:       off
```

`(x-get-resource "cursorBlink" "CursorBlink")` returns `nil`.
