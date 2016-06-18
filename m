From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Out-of-box experience
Date: Sat, 18 Jun 2016 21:19:54 +0000
Message-ID: <15293.c226965506@nixpkgs.nixlore.dev>
In-Reply-To: <15293@nixpkgs.nixlore.dev>
References: <15293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15293#issuecomment-226965506
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that doesn't make too much sense, the grsecurity module disables the requisite chroot restrictions. Now, if you just set the kernel and nothing else, that'll fail, by design --- is that what you did?
