From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sat, 02 Nov 2013 06:16:58 +0000
Message-ID: <1119.c27616654@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27616654
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of virt-manager packaged by Nix is "0.9.1". Looks like the [latest release](http://virt-manager.org/download/) of virt-manager, 0.10.0, ported from "gconf" to "gsettings".

We should package virt-manager 0.10.0. Then, I can install that to see if this issue still exists. Should we make a new Nix package? Or upgrade the current package?
