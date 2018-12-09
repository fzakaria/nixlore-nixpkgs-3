From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/i3wm: fix terminal title (test is broken on master)
Date: Sun, 09 Dec 2018 18:17:04 +0000
Message-ID: <51792.c445559189@nixpkgs.nixlore.dev>
In-Reply-To: <51792@nixpkgs.nixlore.dev>
References: <51792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51792#issuecomment-445559189
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry :-(

https://github.com/NixOS/nixpkgs/blob/373be8207ac409f752dbea66d4ff00a653d5b620/nixos/tests/gnome3.nix#L36

Agree that GNOME test should be updated:

```perl
$machine->sleep(2);
$machine->waitForWindow(qr/alice.*machine/);
```
