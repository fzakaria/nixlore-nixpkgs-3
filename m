From: "expelledboy" <expelledboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tmux Copy/Paste/Scroll in Darwin
Date: Wed, 30 Oct 2019 07:35:33 +0000
Message-ID: <71810.c547773503@nixpkgs.nixlore.dev>
In-Reply-To: <71810@nixpkgs.nixlore.dev>
References: <71810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71810#issuecomment-547773503
X-GitHub-Login: expelledboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No copying occurs. I have tried setting the `default-command` to use `reattach-to-user-namespace`, both the one I installed using brew and nix.

Does anyone have a working example with nix+darwin+tmux(+alactritty)?
