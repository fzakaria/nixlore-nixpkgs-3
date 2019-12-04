From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django: 1.11.24 -> 1.11.26
Date: Wed, 04 Dec 2019 11:43:26 +0000
Message-ID: <74902.c561608278@nixpkgs.nixlore.dev>
In-Reply-To: <74902@nixpkgs.nixlore.dev>
References: <74902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74902#issuecomment-561608278
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, python2 is close to retirement (less than 1 month from now https://pythonclock.org/). Having projects dropping its support is a good thing if you ask me.

From what I can see, all the 26 failed dependent derivations also fails on master, this is not linked to this PR.
