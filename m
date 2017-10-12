From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses apps get displayed incorrectly
Date: Thu, 12 Oct 2017 11:40:48 +0000
Message-ID: <29355.c336102300@nixpkgs.nixlore.dev>
In-Reply-To: <29355@nixpkgs.nixlore.dev>
References: <29355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29355#issuecomment-336102300
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is related, but I've had some weird glitches with ncmpcpp and cli-visualizer. What worked for me is doing `export TERM=xterm-termite`, which prevents glitches in both of those.
