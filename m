From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: better fix for aarch64 bug
Date: Tue, 08 May 2018 20:08:13 +0000
Message-ID: <40151.c387526469@nixpkgs.nixlore.dev>
In-Reply-To: <40151@nixpkgs.nixlore.dev>
References: <40151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40151#issuecomment-387526469
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll address darwin failure separately.

On Tue, May 8, 2018, 1:04 PM GrahamC of Borg <notifications@github.com>
wrote:

> Failure on x86_64-darwin (full log)
> <https://logs.nix.ci/?key=nixos/nixpkgs.40151&attempt_id=9d281b0f-8521-46bb-a5fb-015d299815dd>
>
> Attempted: sit
> Partial log (click to expand)
>
>           clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
>
>
> error: aborting due to previous error
>
> error: Could not compile `sit-web`.
>
> To learn more, run the command again with --verbose.
> builder for '/nix/store/6mmkzjg3s6n4rd70chjrms8i1npxrnfp-sit-0.3.2.drv' failed with exit code 101
> error: build of '/nix/store/6mmkzjg3s6n4rd70chjrms8i1npxrnfp-sit-0.3.2.drv' failed
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/40151#issuecomment-387525586>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAABxGDwFNlRugjqsQ5gXseSXevcCGuMks5twfpjgaJpZM4T1ydV>
> .
>
