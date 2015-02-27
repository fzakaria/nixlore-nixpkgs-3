From: "joehillen" <joehillen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS fails during nixos-install in Virtualbox
Date: Fri, 27 Feb 2015 04:34:15 +0000
Message-ID: <6066.c76329254@nixpkgs.nixlore.dev>
In-Reply-To: <6066@nixpkgs.nixlore.dev>
References: <6066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6066#issuecomment-76329254
X-GitHub-Login: joehillen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to give a little status update on this.

The issue is fixed in master, but I have no idea which commit did it. I tried to do a bisect to find it, but no luck.

Right now I'm working through a bisect of the release-14.12 branch to try to find the commit that caused it.

The tests take a long time, anywhere from 30 minutes to 4 hours each, but hopefully I'll find it.
