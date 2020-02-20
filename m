From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysam: 0.15.3 -> 0.15.4 (and disabling tests)
Date: Thu, 20 Feb 2020 15:32:32 +0000
Message-ID: <80625.c589129663@nixpkgs.nixlore.dev>
In-Reply-To: <80625@nixpkgs.nixlore.dev>
References: <80625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80625#issuecomment-589129663
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests have been disabled due to upstream test data incompatibilities with `samtools 1.10`.
See related issue: https://github.com/NixOS/nixpkgs/issues/79548 for additional discussion as well as https://github.com/pysam-developers/pysam/pull/890 

Tests are to be re-enabled once upstream issues are fixed.
