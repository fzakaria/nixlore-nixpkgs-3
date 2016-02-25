From: "assaf758" <assaf758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add truecolor support for tmux (from upstream master)
Date: Thu, 25 Feb 2016 11:07:43 +0000
Message-ID: <12838.c188731595@nixpkgs.nixlore.dev>
In-Reply-To: <12838@nixpkgs.nixlore.dev>
References: <12838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12838#issuecomment-188731595
X-GitHub-Login: assaf758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying 24bit-color support, I noticed there is some issue (when comparing to non-tmux terminal) - see http://ibin.co/2YAmCLcoBNRC.
Happens with two tests (see below) and two terminals (termite and gnome-terminal):
https://raw.githubusercontent.com/robertknight/konsole/master/tests/color-spaces.pl
https://github.com/gnachman/iTerm2/blob/master/tests/24-bit-color.sh
