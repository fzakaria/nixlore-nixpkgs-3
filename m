From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Wed, 22 Feb 2017 01:31:57 +0000
Message-ID: <22729.c281539225@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-281539225
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>We could also simply write our own version as well.

Why? There are more important things to do. Just replace with the most official version and get it to work.

>if we want to use /etc/os-release instead

is there any advantage to not use the common path? some scripts may depend on that path or people just `cat` it

>The LSB Download page is temporarily down, and will be made available shortly.

Time to have an IPFS mirror of all our sources. So wait if it comes up again the next days, maybe ask, or else use the 4.1 from bzw repo.

When `lsb_release` works we can propose deleting `nixos-version` and just refer to it in the issue template and manual.
