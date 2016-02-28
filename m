From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: init -> 2.1.0
Date: Sun, 28 Feb 2016 03:48:36 +0000
Message-ID: <12071.c189776153@nixpkgs.nixlore.dev>
In-Reply-To: <12071@nixpkgs.nixlore.dev>
References: <12071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12071#issuecomment-189776153
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you will have to patch the Makefile so it doesn't create these files/directories, or if they are needed let the Makefile install them into `$out` somewhere and make sure softhsm can find it.
