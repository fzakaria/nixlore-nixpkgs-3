From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: patch wrong st-0.7 terminfo
Date: Thu, 09 Aug 2018 06:25:50 +0000
Message-ID: <44811.c411650676@nixpkgs.nixlore.dev>
In-Reply-To: <44811@nixpkgs.nixlore.dev>
References: <44811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44811#issuecomment-411650676
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji The corrected attribute is an extension of the terminfo database by tmux, which is described in the manual page of tmux. As the entry for suckless terminal is corrected you need at least tmux and st to reproduce the issue. neovim is just used to trigger the bug, by using a program, which tries to do something, which yields in tmux using the entry.

@xeji @Ma27 I will investigate, wether that patch is already upstream or I try to send it upstream. But here I will need a few hours.
