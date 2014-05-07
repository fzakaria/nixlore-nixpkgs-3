From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Haskell expressions, update one, tweak another to build on Darwin
Date: Wed, 07 May 2014 09:24:57 +0000
Message-ID: <2513.c42406156@nixpkgs.nixlore.dev>
In-Reply-To: <2513@nixpkgs.nixlore.dev>
References: <2513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2513#issuecomment-42406156
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that you want to disable Shake test suite on Darwin. The author of that package, @ndmitchell, is very responsive to bug reports, and he has always addressed issues that we've had in Nix very quickly. If it's at all possible, could you please paste a log of the build error that you're seeing on your machine so that he has a chance to fix the issue?

Also, commit 0235fe48190831cb0c6ccc87462b6cde063bb25a updated Shake to a new version that fixes some of the test suite failures we've seen in the past. Maybe that update helps on Darwin, too?
