From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-annex: wrap binary on not-Linux to use Nixpkgs' coreutils
Date: Sun, 06 Jan 2019 10:43:31 +0000
Message-ID: <53480.c451731778@nixpkgs.nixlore.dev>
In-Reply-To: <53480@nixpkgs.nixlore.dev>
References: <53480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53480#issuecomment-451731778
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 

> to wrap unconditionally, or just on Darwin?

Maybe, `not isLinux`?

_By the way, `cc` has an `isGNU` flag, we actually need something like this here :)._
