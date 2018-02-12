From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as service -> replace emacs by emacsclient in relevant .desktop file
Date: Mon, 12 Feb 2018 12:45:28 +0000
Message-ID: <30396.c364912514@nixpkgs.nixlore.dev>
In-Reply-To: <30396@nixpkgs.nixlore.dev>
References: <30396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30396#issuecomment-364912514
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so? 
```
$ grep -R 'emacs' /run/current-system/sw/share/applications/
/run/current-system/sw/share/applications/emacs.desktop:Exec=emacs %F
/run/current-system/sw/share/applications/emacs.desktop:Icon=emacs
```
