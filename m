From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Fri, 13 May 2022 22:37:58 +0000
Message-ID: <78449.c1126556528@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-1126556528
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason, `anki-bin` is broken for me, so I use the flatpak version. It's interesting to hear that is not the case for everyone - this is the first time I encountered 'works fine on my machine' type of problem on NixOS.

This could be due to the version and whether or not you're using xorg vs wayland.  See my comment regarding issues with anki-bin: https://github.com/ankitects/anki/issues/1767#issuecomment-1126555752

In short, anki-bin works fine from the 21.11 channel, but doesn't from unstable when using sway.
