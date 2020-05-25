From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix inconsistent caching of VM xchg dirs
Date: Mon, 25 May 2020 08:58:59 +0000
Message-ID: <82258.c633463166@nixpkgs.nixlore.dev>
In-Reply-To: <82258@nixpkgs.nixlore.dev>
References: <82258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82258#issuecomment-633463166
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli removing the `sync` in the test driver will lead to bugs in case we add a cached backend in the future. I'll let you decide whether to drop it.
