From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bioconductor: 3.4 -> 3.6
Date: Tue, 20 Feb 2018 16:32:30 +0000
Message-ID: <35023.c367035612@nixpkgs.nixlore.dev>
In-Reply-To: <35023@nixpkgs.nixlore.dev>
References: <35023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35023#issuecomment-367035612
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The number of broken builds increased from 500 to 1400. A good chunk of those failures seem to be caused by this issue: https://hydra.nixos.org/build/69692858. Apparently, `GenomicRanges_1.30.1.tar.gz` is not available for download?
