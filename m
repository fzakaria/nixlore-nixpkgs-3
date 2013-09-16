From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 12:36:17 +0000
Message-ID: <967.c24506489@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24506489
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with Peter that tests like these should really be incorporated upstream rather than in Nixpkgs. (It's not a  "very basic sanity check": it's over 100 lines of code.)

Also, my main objection to versionedDerivation in this case is that you probably shouldn't be including multiple versions in the first place. Especially when they're both called "bup-0.25-rc1-107-g96c6fa2".
