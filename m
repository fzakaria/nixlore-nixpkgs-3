From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override zlib with .extend overlay
Date: Sun, 20 Oct 2019 02:56:19 +0000
Message-ID: <61682.c544215621@nixpkgs.nixlore.dev>
In-Reply-To: <61682@nixpkgs.nixlore.dev>
References: <61682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61682#issuecomment-544215621
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If found that a recent `master` commit 39769df9dfa63263850e9c4f6f771873b89198b5 by @domenkozar makes all my checks in

https://github.com/nh2/static-haskell-nix/blob/3d49955bc05ddeac9cfd620e5f9eaf299f89a5df/survey/default.nix#L565-L579

trigger.

That is not so good for me, because I added those checks to ensure I don't accidentally use the non-overridden packages.
