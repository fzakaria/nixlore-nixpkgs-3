From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbutils: patch hashbang of lsusb.py
Date: Sat, 01 Dec 2018 15:53:10 +0000
Message-ID: <51312.c443435763@nixpkgs.nixlore.dev>
In-Reply-To: <51312@nixpkgs.nixlore.dev>
References: <51312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51312#issuecomment-443435763
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR based on @jtojnar's changes and added an optional `pythonSupport` flag, defaulting to false. I also introduced a new `usbutilsFull` package, which sets this flag to true and installs the `usbutils` with Python3 support. This solution is inspired by @Mic92's proposal.
