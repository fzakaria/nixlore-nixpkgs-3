From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add icu support
Date: Sat, 11 Feb 2017 10:18:10 +0000
Message-ID: <22649.c279134783@nixpkgs.nixlore.dev>
In-Reply-To: <22649@nixpkgs.nixlore.dev>
References: <22649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22649#issuecomment-279134783
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch @FRidh!

Indeed, the changed order of the buildinputs was enough to cause a massive rebuild.

I managed to massage it into submission (at least according to ```nox-review```) so it should be OK now.
