From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] Mark various versions of firefox and derivatives as vulnerable
Date: Fri, 10 Jan 2020 11:14:02 +0000
Message-ID: <77398.c572994454@nixpkgs.nixlore.dev>
In-Reply-To: <77398@nixpkgs.nixlore.dev>
References: <77398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77398#issuecomment-572994454
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this fails evaluation and is by design… I also don't think a backport is trivial - usually firefox updates trigger world rebuilds due to nss updates, so it might be best to just close this PR, sorry for the fuzz.

We should indeed show more prominently on the website about how long we backport security fixes to older releases, I opened https://github.com/NixOS/nixos-homepage/issues/325.
