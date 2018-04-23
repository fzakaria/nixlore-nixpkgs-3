From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Mon, 23 Apr 2018 04:58:54 +0000
Message-ID: <38535.c383454420@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-383454420
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Your snippet works well only for a very small number of prompts.

Something like this should be done by inspecting terminfo. `walters` was a nice single-line prompt that did all the right things on `linux`, `rxvt*`, `tmux`, and the serial tty (e.g. picocom) by default (before they broke it).
