From: "lhindir" <lhindir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Sun, 25 Aug 2019 00:22:50 +0000
Message-ID: <37857.c524590140@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-524590140
X-GitHub-Login: lhindir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hp-setup` doesn't even work for me. It's a similar python-dbus error. It first prints `warning: python-dbus not installed`, and then a traceback on line `import dbus`: `ImportError: No module named dbus`. I'm on 19.03, nixos-unstable, and hplip version 3.19.6.

I get the same output as yours from hp-doctor dependencies except python-dbus is not found. I'm guessing your output was from before problem 2 was fixed.
