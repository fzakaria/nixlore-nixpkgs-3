From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 2015-07-02 -> 20160619
Date: Tue, 19 Jul 2016 13:37:17 +0000
Message-ID: <17098.c233634733@nixpkgs.nixlore.dev>
In-Reply-To: <17098@nixpkgs.nixlore.dev>
References: <17098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17098#issuecomment-233634733
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiled it locally just fine (surprisingly long compile.) It starts, but I don't have JACK. Then it tries to run xmessage but I don't have it:
```
$ /nix/store/061rg3iln81qqvd7h95g8mlpyr2zrcvi-x42-plugins-20160619/bin/x42-scope 
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
jack_client_open() failed, status = 0x11
Unable to connect to JACK server
cannot connect to JACK.
bye.
sh: xmessage: command not found
```
which isn't any different than what master does.

---

Review status: 0 of 1 files reviewed at latest revision, all discussions resolved, some commit checks broke.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17098#-:-KN2MItotKP2pZofXbID:1709723203)_
