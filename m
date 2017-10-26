From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Thu, 26 Oct 2017 09:55:13 +0000
Message-ID: <30551.c339614727@nixpkgs.nixlore.dev>
In-Reply-To: <30551@nixpkgs.nixlore.dev>
References: <30551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-339614727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I have `virtualisation.virtualbox.host.enable = true` it provides me with `/run/wrappers/bin/VirtualBox`. Then, when I run it:

    sudo strace VirtualBox

I get https://gist.github.com/ebzzry/3dba05831d2652b37e6065d6899cd232.

When I install VirtualBox via nix-env, then run it:

    ~/.nix-profile/bin/VirtualBox

I get

![this](https://i.imgur.com/imdaD9D.png)

and

![this](https://i.imgur.com/lMaJSqt.png).
