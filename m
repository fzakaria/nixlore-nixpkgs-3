From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux "crashes???" when konsole tab is closed
Date: Sun, 25 Feb 2018 17:14:48 +0000
Message-ID: <35415.c368326382@nixpkgs.nixlore.dev>
In-Reply-To: <35415@nixpkgs.nixlore.dev>
References: <35415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35415#issuecomment-368326382
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by doing `loginctl enable-linger $USER`, where `$USER` is your user.
