From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: needs packaging: Eclipse Memory Analyzer
Date: Sun, 28 Jun 2020 01:23:55 +0000
Message-ID: <43611.c650663650@nixpkgs.nixlore.dev>
In-Reply-To: <43611@nixpkgs.nixlore.dev>
References: <43611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43611#issuecomment-650663650
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news @phdoerfler, I have a working package! Thank you for poking on this issue!!

My config unfortunately wasn't as transferable as I've expected but I was able to reuse most of the eclipse builder expression https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/eclipse/build-eclipse.nix. It was even possible to get around the gtk3 problem just by using jdk11. The suggestion that jdk may be a problem came from https://bugs.eclipse.org/bugs/show_bug.cgi?id=430736#c61 comment.

I'll be glad if you test this.
