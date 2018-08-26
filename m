From: "kyrias" <kyrias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Using X without a Display Manager
Date: Sun, 26 Aug 2018 00:55:02 +0000
Message-ID: <13339.c416006151@nixpkgs.nixlore.dev>
In-Reply-To: <13339@nixpkgs.nixlore.dev>
References: <13339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13339#issuecomment-416006151
X-GitHub-Login: kyrias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old issue, but since this readily comes up when searching for this topic, I figured I'd at least respond to this:

> In particular, this makes it impossible to use a logged in session at some terminal to launch an Xorg session (that will naturally be on another terminal)

No, it will not necessarily "naturally" be on another terminal, you can just tell Xorg to start on the current tty and it will happily comply.
