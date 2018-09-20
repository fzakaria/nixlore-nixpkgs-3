From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs-1.44.4 fails to build under musl
Date: Thu, 20 Sep 2018 04:24:48 +0000
Message-ID: <46923.c423035960@nixpkgs.nixlore.dev>
In-Reply-To: <46923@nixpkgs.nixlore.dev>
References: <46923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46923#issuecomment-423035960
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this some time ago, but it's been a long cycle for staging and apparently hasn't made it to master yet.

https://github.com/NixOS/nixpkgs/pull/45703

Almost a month ago :(.  Hopefully makes it to master soon, if not perhaps folks will be okay if we pick it-- this has caused me some pain as well.

Hooray for using pkgsMusl and hopefully we'll get this working for you soon.
