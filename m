From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider: debug mode doesn't work cause of hard-coded path to 'stat'
Date: Sun, 07 Jun 2020 07:15:57 +0000
Message-ID: <37251.c640169395@nixpkgs.nixlore.dev>
In-Reply-To: <37251@nixpkgs.nixlore.dev>
References: <37251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37251#issuecomment-640169395
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested again with `jetbrains.rider` from `20.03` channel together with `dotnet-sdk` and placing a breakpoint and running it in debug mode works fine.
