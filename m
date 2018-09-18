From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Tue, 18 Sep 2018 23:46:13 +0000
Message-ID: <45708.c422596068@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-422596068
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version 7.3 and later require that you download a corresponding (or possibly later) version of libatomic_ops, which should be available in https://github.com/ivmai/libatomic_ops/wiki/Download. The libatomic_ops version corresponding to a particular gc version is the one with the highest version number less than or equal to the gc version number. The current version is also available as gc_source/libatomic_ops-7.6.6.tar.gz.

Sounds like this depends on #46253.
