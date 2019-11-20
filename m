From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: jasper-2.0.16: 1 advisory
Date: Wed, 20 Nov 2019 14:01:07 +0000
Message-ID: <73654.c556015499@nixpkgs.nixlore.dev>
In-Reply-To: <73654@nixpkgs.nixlore.dev>
References: <73654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73654#issuecomment-556015499
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well in fact no, this particular CVE is in [FLIF](http://flif.info/) (which we don't ship), not in jasper

[...] `read_chunk function in flif-dec.cpp in Free Lossless Image Format (FLIF) 0.3` [...]
