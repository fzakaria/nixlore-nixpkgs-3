From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo/capabilities are badly broken on nixos-unstable
Date: Sat, 11 Nov 2017 07:41:09 +0000
Message-ID: <31516.c343647293@nixpkgs.nixlore.dev>
In-Reply-To: <31516@nixpkgs.nixlore.dev>
References: <31516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31516#issuecomment-343647293
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo works for me on the latest unstable:
```
[gebner:~/tmp] $ sudo ls
[sudo] password for gebner:
README.md
```

I'm on `98fcc3bd5d`, which seems to be the latest nixos-unstable channel update.  I couldn't find your `03fb63f4fa3` commit on nixpkgs, do you have local changes that could cause this issue?

EDIT: I forgot that I'm actually on unstable-small, I'll try again using unstable.  EDIT2: I can't reproduce it on either unstable, unstable-small, or master.
