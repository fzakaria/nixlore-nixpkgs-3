From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Numerical computing overhaul
Date: Sun, 07 Jun 2015 18:51:59 +0000
Message-ID: <8182.c109788200@nixpkgs.nixlore.dev>
In-Reply-To: <8182@nixpkgs.nixlore.dev>
References: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182#issuecomment-109788200
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added two commits to switch Octave and its dependencies to OpenBLAS.

A quick `grep` reveals that only a few packages still require ATLAS, so I'll go for broke and switch them all.
