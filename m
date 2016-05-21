From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound service: do not initialize root cert when enableRootTrustAnchor is false
Date: Sat, 21 May 2016 20:26:11 +0000
Message-ID: <15605.c220798573@nixpkgs.nixlore.dev>
In-Reply-To: <15605@nixpkgs.nixlore.dev>
References: <15605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15605#issuecomment-220798573
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, thanks a lot! You're also right about the internet connection, maybe we should fetch the root anchors ourselves with `fetchurl`.

We generally have the policy to push commits to master first and then cherry-pick into the relevant release branches. As you would have to open a new pull request for this, I'll just push it manually.
