From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: do a release build (without -g)
Date: Thu, 25 Jun 2020 01:31:51 +0000
Message-ID: <84867.r437111956@nixpkgs.nixlore.dev>
In-Reply-To: <84867@nixpkgs.nixlore.dev>
References: <84867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84867#pullrequestreview-437111956
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As there's new activity on this PR, I'll make my [request](https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-612029854) explicit using Github's review functionionality as usual (not sure why I didn't do it originally):

> This could be made conditional on `$dontStrip`

I think we should do that, and I also think we should make it `dontStrip` on OSX only if the findings from https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-612449661 are still true.
