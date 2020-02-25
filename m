From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trv: remove at 0.1.3
Date: Tue, 25 Feb 2020 11:02:03 +0000
Message-ID: <80654.c590811036@nixpkgs.nixlore.dev>
In-Reply-To: <80654@nixpkgs.nixlore.dev>
References: <80654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80654#issuecomment-590811036
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, `cohttp_p4` has been broken by the recent update of `glibc` (#66528). This might be related to the change of `makedev` described in the release notes: https://www.sourceware.org/ml/libc-alpha/2018-08/msg00003.html

So this removal “fixes” that failure.
