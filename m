From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.7 -> 2.9
Date: Wed, 14 Nov 2018 21:08:07 +0000
Message-ID: <50362.c438819181@nixpkgs.nixlore.dev>
In-Reply-To: <50362@nixpkgs.nixlore.dev>
References: <50362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50362#issuecomment-438819181
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue for linking failure `undefined reference to x265::detect512()` on ARM is [#442](https://bitbucket.org/multicoreware/x265/issues/442/detect512-is-needed-on-all-architectures)
Fixed with commit  [471726d](https://bitbucket.org/multicoreware/x265/commits/471726d3a046) -->I'm going to fetchpatch this
