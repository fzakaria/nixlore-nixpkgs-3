From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hnix doesn't build on nixos-unstable
Date: Wed, 11 Mar 2020 11:44:46 +0000
Message-ID: <82233.c597586173@nixpkgs.nixlore.dev>
In-Reply-To: <82233@nixpkgs.nixlore.dev>
References: <82233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82233#issuecomment-597586173
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli if you're interested in getting `hnix` into Stackage, you can probably just send a PR to Stackage adding libraries like `hashing`, `monadlist`, and `ref-tf`.

As long as those libraries already build in stackage nightly, this is normally a pretty easy process.

If those libraries don't already build in Stackage nightly, you'll have to send PRs updating them, and then get the maintainer to make a release to Hackage.
