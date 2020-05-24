From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix inconsistent caching of VM xchg dirs
Date: Sun, 24 May 2020 17:55:29 +0000
Message-ID: <82258.c633267278@nixpkgs.nixlore.dev>
In-Reply-To: <82258@nixpkgs.nixlore.dev>
References: <82258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82258#issuecomment-633267278
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JJJollyjim, can you take a look at this?

@erikarvstedt We might also then be able to drop the `sync` commands from the `copy_from_host` method introduced in 798fcaafa4e9212e13c04f101794be83fbd56ba9.
