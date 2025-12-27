From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Sat, 27 Dec 2025 03:01:10 +0000
Message-ID: <65000.c3693601928@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-3693601928
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same situation with Firefox.

https://github.com/NixOS/nixpkgs/issues/243554#issuecomment-1643547984
> Alternatively, build Firefox with `jemallocSupport = false` or try out `--enable-replace-malloc`.
