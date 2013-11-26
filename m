From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Tue, 26 Nov 2013 01:30:26 +0000
Message-ID: <1119.c29260144@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-29260144
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly looked and found a few other dependencies which use the `gtk` package, which is Gtk 2 - `python-packages.pyGtkGlade` which uses `gnome` and its `libglade` package.

We have to upgrade that package, too? I'll look at this more closely later. I didn't look at all dependencies, so there could be others besides `pyGtkGlade`.
