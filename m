From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sat, 03 Jul 2021 01:57:52 +0000
Message-ID: <61575.c873326864@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-873326864
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are still on 8.6.5. I've tried and failed moving to 8.8._, 8.10._ and 8.12.* -- while I can get GHC to build, it segfaults when compiling our repository. These could be real GHC bugs, but I suspect have something to do with the fact our GHC is linked with Musl

@lunaris I'm in the middle of figuring out the segfault (or at least: a segfault) currently: https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-873099795
