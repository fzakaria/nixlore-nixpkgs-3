From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Wed, 15 Aug 2018 22:41:41 +0000
Message-ID: <45013.c413361916@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413361916
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I thought we already updated to `0.3.2` in nixpkgs and that might be responsible. Then I'm out of ideas, we should ask upstream. If you don't want to wait for an upstream reply, I'd be fine with conditionally (on darwin) using whatever blas implementation works for now.
