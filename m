From: "xdbob" <xdbob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: add patch to allow setting session
Date: Mon, 20 Jan 2020 15:40:53 +0000
Message-ID: <78059.c576327975@nixpkgs.nixlore.dev>
In-Reply-To: <78059@nixpkgs.nixlore.dev>
References: <78059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78059#issuecomment-576327975
X-GitHub-Login: xdbob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And by the way, if you are interested in the feature I have a branch keeping the logind's `LockedInt` status up to date: https://github.com/xdbob/xss-lock/tree/locked_hint

I can also tag a release for the occasion (I used master for months without issue).

PS: I don't use xss-lock anymore (wayland <3) but if someone is willing to test the patches I am willing to keep maintaining it and reviewing the patches
