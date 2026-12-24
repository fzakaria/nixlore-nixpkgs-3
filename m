From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] openur-ffmpeg: 9.0.2.508 -> 9.1.0.534
Date: Thu, 24 Dec 2026 09:35:40 +0000
Message-ID: <606295.r6494194684@nixpkgs.nixlore.dev>
In-Reply-To: <606295@nixpkgs.nixlore.dev>
References: <606295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606295#pullrequestreview-6494194684
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224093540.qrDoGHrU8mLvFOWj4XOp5mpuQsd2Lg-h4a_kydLdL_I@z>

Changes requested.

As you can see from CI, this PR breaks evaluation:
> error: function 'anonymous lambda' called with unexpected argument 'withCurl'
