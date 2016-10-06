From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Thu, 06 Oct 2016 15:30:45 +0000
Message-ID: <19081.c251998828@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-251998828
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First problem: I'm using the nixos module 'Emacs'  (systemd service for emacs daemon) and the client won't start:

```
$ emacsclient -c .bashrc 
Waiting for Emacs...
*ERROR*: Display :0 can’t be opened
```
