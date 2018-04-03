From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 17.3.6 -> 17.3.7 -> 18.0.0, llvm6, libdrm bump
Date: Tue, 03 Apr 2018 07:25:59 +0000
Message-ID: <38360.c378154330@nixpkgs.nixlore.dev>
In-Reply-To: <38360@nixpkgs.nixlore.dev>
References: <38360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38360#issuecomment-378154330
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream considers `mesa-*.0.0` as testing releases and recommends only the next release for general usage.  That's what I/we've been following in nixpkgs so far.  The other parts seem OK to me, though I haven't done any testing etc.  `libdrm` is also in #38217.
