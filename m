From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Wed, 08 Feb 2023 15:26:16 +0000
Message-ID: <77971.c1422779997@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-1422779997
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ideally it'd update packages that it finds in cache (or that are simply pre-built binaries?) and skip the ones it doesn't find instead of falling back to building them from source.

Generally speaking your system is updated or not updated with no middle state - this is the value behind NixOS.

> A toggle or way to compleatly prevent the update if any package is not found in cache would also be a solution, but a less desireable one by my view

If those are the options then this is the solution you should aim for.
