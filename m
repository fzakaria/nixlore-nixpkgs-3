From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Wed, 24 Jul 2019 03:15:01 +0000
Message-ID: <51235.c514462591@nixpkgs.nixlore.dev>
In-Reply-To: <51235@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#issuecomment-514462591
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jul 23 22:34:51 iapetus y4wv84dd10iqgjb0n2i5d9a1r65y319i-unit-script-nzbget-pre-start[8524]: /var/lib/nzbget/nzbget.conf not found. Copying default config /nix/store/h8v16pj65vvswdq4lfqdx0gp5w0qx9hg-nzbget-20.0/share/nzbget/nzbget.conf to /var/lib/nzbget/nzbget.conf
Jul 23 22:34:51 iapetus y4wv84dd10iqgjb0n2i5d9a1r65y319i-unit-script-nzbget-pre-start[8524]: install: cannot create regular file '/var/lib/nzbget/nzbget.conf': No such file or directory
```
I don't think I have the changes from #60019, since I got the `... Copying default config ...` message.
I've since switched to having the config file in the nix store. I think this error report can be disregarded. :)
