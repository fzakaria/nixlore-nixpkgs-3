From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session permanently locked
Date: Tue, 22 Oct 2019 21:45:22 +0000
Message-ID: <71679.c545169676@nixpkgs.nixlore.dev>
In-Reply-To: <71679@nixpkgs.nixlore.dev>
References: <71679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71679#issuecomment-545169676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're in luck, because this just got fixed https://github.com/NixOS/nixpkgs/issues/69399 and will be in the channels soon.

As a workaround you can switch to `tty1` and do `loginctl list-sessions` and do `loginctl unlock-session $number` to unlock it.
