From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] gitlab: 11.10.4 -> 11.11.3
Date: Sat, 15 Jun 2019 19:39:11 +0000
Message-ID: <63056.c502393998@nixpkgs.nixlore.dev>
In-Reply-To: <63056@nixpkgs.nixlore.dev>
References: <63056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63056#issuecomment-502393998
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was mistaken - had a remote builder, which swallowed some of the output. For me, it fails in the `ar` step, too.

It looks like the `rcs` part from `ar rcs` in grpc's Makefile is being thrown away.
