From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyarrow: fix build
Date: Tue, 26 Mar 2019 12:10:18 +0000
Message-ID: <58326.c476597769@nixpkgs.nixlore.dev>
In-Reply-To: <58326@nixpkgs.nixlore.dev>
References: <58326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58326#issuecomment-476597769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen the tests failing to bind to `127.0.0.1:0` on Darwin several times, but not on Linux. I'm wondering whether that's due to some sandboxing.
