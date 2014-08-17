From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 7.8.3 from nixpkgs emits readlink and compiler warnings on OS X 10.9.4
Date: Sun, 17 Aug 2014 11:47:05 +0000
Message-ID: <3641.c52419819@nixpkgs.nixlore.dev>
In-Reply-To: <3641@nixpkgs.nixlore.dev>
References: <3641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3641#issuecomment-52419819
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to install `coreutils` on Darwin? If it is, then please add that package to your profile so that `type -p readlink` refers to a version of that program that knows the `-f` flag.
