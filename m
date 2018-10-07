From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simutrans: Fix hash of pak128
Date: Sun, 07 Oct 2018 20:34:05 +0000
Message-ID: <48009.r162303651@nixpkgs.nixlore.dev>
In-Reply-To: <48009@nixpkgs.nixlore.dev>
References: <48009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48009#pullrequestreview-162303651
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The archive located at https://sourceforge.net/projects/simutrans/files/pak128/pak128%20for%20ST%20120.2.2%20%282.7%2C%20minor%20changes%29/pak128.zip/download actually has the SHA2-256 hash *1x6g6yfv1hvjyh3ciccly1i2k2n2b63dw694gdg4j90a543rmclg*

It's `srcPath` which is incorrect: it's missing the **.zip** at the end
