From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: aborting with `libgcc_s.so.1 must be installed for pthread_cancel to work`
Date: Thu, 14 Nov 2019 03:51:55 +0000
Message-ID: <72818.c553712730@nixpkgs.nixlore.dev>
In-Reply-To: <72818@nixpkgs.nixlore.dev>
References: <72818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72818#issuecomment-553712730
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 I can't reproduce this issue either.

What do you see when running `ldd /nix/store/l1l85wlapggm9jiqyxxbj2gggmljn75m-keepassxc-2.5.0/bin/.keepassxc-wrapped`?
