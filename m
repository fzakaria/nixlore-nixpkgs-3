From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set CONFIG_SHELL to stdenv.shell in default builder
Date: Fri, 28 Dec 2012 11:19:51 +0000
Message-ID: <233.c11729901@nixpkgs.nixlore.dev>
In-Reply-To: <233@nixpkgs.nixlore.dev>
References: <233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233#issuecomment-11729901
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iirc, you try to bootstraps from nixpkgs master with armv5tel... it may be that there is some impurity I unnoticed; the 'stdenv' in nixpkgs master has been built by me only in NixOS. So I had no /usr, and only /bin/sh.

And this is exactly what I am trying to do.

I am waiting to see whether I will get succesful build with two changes, before unrolling either
