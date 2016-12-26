From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ddclient: Make it work.
Date: Mon, 26 Dec 2016 21:02:06 +0000
Message-ID: <21417.c269241587@nixpkgs.nixlore.dev>
In-Reply-To: <21417@nixpkgs.nixlore.dev>
References: <21417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269241587
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, according to the documentation, the [default value](https://sourceforge.net/p/ddclient/wiki/usage/) for server (presuming none is set) is members.dyndns.org. I simply copied that. At the moment ddclient simply doesn't work at all unless you manually set the server, so I fail to see how this isn't an improvement.

As for the path, `/etc/ddclient.conf` does not compare equal to `"/etc/ddclient.conf"`.
