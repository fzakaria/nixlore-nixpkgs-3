From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix 'nproc not found' on darwin
Date: Tue, 11 Oct 2016 12:40:27 +0000
Message-ID: <19450.c252905330@nixpkgs.nixlore.dev>
In-Reply-To: <19450@nixpkgs.nixlore.dev>
References: <19450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19450#issuecomment-252905330
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've grep'ed python 3.5.2 for `hw.ncpu`, `sysctl` and `nproc` and saw nothing relevant
