From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 21 Jan 2018 16:23:40 +0000
Message-ID: <34084.c359260372@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359260372
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar wait, as I see it the `cfg.size` is the option the user would set with `services.chrome-remote-desktop.size` and it is the screen resolution of remote desktop (check out the script from aur for details). Does this conflict with some internal part of nix? I'll change it to `screenSize` then.
