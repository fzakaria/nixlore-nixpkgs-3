From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Update to Mariadb 10.2
Date: Thu, 28 Dec 2017 21:55:12 +0000
Message-ID: <30546.c354363957@nixpkgs.nixlore.dev>
In-Reply-To: <30546@nixpkgs.nixlore.dev>
References: <30546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30546#issuecomment-354363957
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These months the rebuilding bottleneck is clearly in Darwin.  The jobset for this branch has no Darwin binaries now, so I'd prefer to merge to staging, in order to reduce Darwin rebuild amounts (by doing multiple Darwin rebuilds together).
