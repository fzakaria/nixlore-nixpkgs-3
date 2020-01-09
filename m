From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Thu, 09 Jan 2020 16:22:41 +0000
Message-ID: <77362.c572636727@nixpkgs.nixlore.dev>
In-Reply-To: <77362@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#issuecomment-572636727
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the failing tests: do you know why? I'm more inclined to fix them than to just skip them.

The code is here: https://git.imag-pim.org/imag/tree/bin/core/imag-link/src/lib.rs?h=v0.10.x#n525

~~It could be that the ofborg instance does not allow access to the filesystem in tests. That could be the problem, because the tests in /bin all require filesystem-access~~. That's wrong actually. I am a bit too tired right now to make such bold guesses :smile:
