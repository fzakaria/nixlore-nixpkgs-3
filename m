From: "ertesx" <ertesx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added compton-git, the Git version of compton.
Date: Thu, 23 Apr 2015 20:06:05 +0000
Message-ID: <7507.c95704330@nixpkgs.nixlore.dev>
In-Reply-To: <7507@nixpkgs.nixlore.dev>
References: <7507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7507#issuecomment-95704330
X-GitHub-Login: ertesx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few benchmarks I could not find any speed difference at all, and that makes sense, because compton is almost entirely render-bound. So if there are no more issues, I think it can be merged.
