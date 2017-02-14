From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: support Haskell Program Coverage (HPC)
Date: Tue, 14 Feb 2017 17:05:37 +0000
Message-ID: <22797.c279769480@nixpkgs.nixlore.dev>
In-Reply-To: <22797@nixpkgs.nixlore.dev>
References: <22797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22797#issuecomment-279769480
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine to guard that switch entirely with a check to ensure we're using GHC 7.8.x or later. I wouldn't bother trying to support coverage on older compilers at all.
