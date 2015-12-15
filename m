From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python scipy: fix tests
Date: Tue, 15 Dec 2015 12:42:47 +0000
Message-ID: <11721.c164752394@nixpkgs.nixlore.dev>
In-Reply-To: <11721@nixpkgs.nixlore.dev>
References: <11721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11721#issuecomment-164752394
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scipy 2.7 fails with `DeprecationWarning: unorderable dtypes; returning scalar but in the future this will be an error`.
This is likely solved with numpy 1.10.2
https://github.com/scipy/scipy/issues/5575
