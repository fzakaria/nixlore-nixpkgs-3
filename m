From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Newer haskell cmdlib version 0.3.6 is no longer marked as broken.
Date: Tue, 18 Aug 2015 10:32:13 +0000
Message-ID: <9316.c132160303@nixpkgs.nixlore.dev>
In-Reply-To: <9316@nixpkgs.nixlore.dev>
References: <9316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9316#issuecomment-132160303
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I format several packages into a paragraph like this, then these overrides are usually related to each other. In this particular case, `darcs-fastconvert` etc. have been disabled because they depend on the broken `cmdlib` library. When that override for `cmdlib` is removed, then the overrides for the other packages should be removed as well.

By the way, I trust you've tested that `cmdlib` actually compiles?
