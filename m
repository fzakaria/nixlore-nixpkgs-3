From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeamSpeak 3, missing libquazip.so
Date: Tue, 13 Oct 2015 07:24:17 +0000
Message-ID: <10356.c147628023@nixpkgs.nixlore.dev>
In-Reply-To: <10356@nixpkgs.nixlore.dev>
References: <10356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10356#issuecomment-147628023
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce, though `quazip` is in the `installPhase` linked. If I put `quazip` in the `buildInputs`, nothing changes.

Maybe the package maintainer should have a look at it: @nathanielbaxter
