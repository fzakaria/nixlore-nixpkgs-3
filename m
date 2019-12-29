From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: Switch to Python 3
Date: Sun, 29 Dec 2019 10:21:32 +0000
Message-ID: <75877.c569492330@nixpkgs.nixlore.dev>
In-Reply-To: <75877@nixpkgs.nixlore.dev>
References: <75877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75877#issuecomment-569492330
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I think that's a good approach. Otherwise, maybe adding a Python2 version of scons as well. E.g. in its `passthru` so it won't show up in the top-level package set.
