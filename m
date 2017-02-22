From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't adjust laptop screen brightness running Gnome
Date: Wed, 22 Feb 2017 21:54:24 +0000
Message-ID: <23083.c281816768@nixpkgs.nixlore.dev>
In-Reply-To: <23083@nixpkgs.nixlore.dev>
References: <23083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23083#issuecomment-281816768
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is independent of the gnome-settings daemon. See this terminal session:

```
ryantm@laptop2 ~/.nixpkgs (master)$ pkexec
pkexec: cannot run `/nix/store/x7g0glbq3c7kl15w1wif3qncq1016wz4-polkit-0.113/bin/pkexec': No such file or directory
ryantm@laptop2 ~/.nixpkgs (master)$ ls -lah `which pkexec`
-r-s--x--x 1 root root 18K Feb 22 12:11 /run/wrappers/bin/pkexec
```
