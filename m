From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.unittest-xml-reporting: 2.4.0 -> 2.5.1
Date: Sun, 05 May 2019 13:25:23 +0000
Message-ID: <60750.c489426281@nixpkgs.nixlore.dev>
In-Reply-To: <60750@nixpkgs.nixlore.dev>
References: <60750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60750#issuecomment-489426281
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On its own this branch fails to build depending package `sasview` because of other brokenness which is fixed in `master`, so once merged with `master`, `nox-review` builds for me, non-nixos linux x86_64.
