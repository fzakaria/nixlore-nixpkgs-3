From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc, gcc: closure-size fixes for ARM targets
Date: Wed, 01 Jun 2016 11:07:47 +0000
Message-ID: <15867.c222961572@nixpkgs.nixlore.dev>
In-Reply-To: <15867@nixpkgs.nixlore.dev>
References: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867#issuecomment-222961572
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the glibc builder is fine.

Removing GCC 4.5 would be fine, except that it does have a in-tree user: `gnat45`, which is the most recent version of `gnat` we have. Would be nice if gnat could be upgraded to a more recent version (@viric?). Or perhaps we should just drop gnat...
