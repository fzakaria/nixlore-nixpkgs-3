From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Fri, 16 Oct 2015 03:35:55 +0000
Message-ID: <10127.c148590858@nixpkgs.nixlore.dev>
In-Reply-To: <10127@nixpkgs.nixlore.dev>
References: <10127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10127#issuecomment-148590858
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am now using the docker version that has since been patched however I have the same issue. 

Currently I have a version with this [change](https://github.com/NixOS/nixpkgs-channels/commit/424e6e501a44dc38c610f6d2039dda1cfafe9490#diff-70bfdd2fa01b2467175956249fd04bc9). I am not a nix expression writer (yet) but perhaps this is causing it to now work again?

I was not able to get in and test it before the channel moved on to this sadly so I cannot confirm that it was working with your change @cransom so it may not be that change that causes the issue to persist.

Would appreciate any assistance!
