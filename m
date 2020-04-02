From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Thu, 02 Apr 2020 00:43:29 +0000
Message-ID: <67032.c607558531@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-607558531
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk I don't have a good suggestion here.

If you can come up with a simple reproducible example, it might be easy for someone to figure out a solution.

I'd suggest creating a separate issue about this, and possibly posting to discourse as well.

---------------------------------------------

Also, there was a big PR touching blas and lapack you might be interested in: https://github.com/NixOS/nixpkgs/pull/83888
