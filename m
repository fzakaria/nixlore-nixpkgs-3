From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpipeline fails to build on OSX
Date: Tue, 31 May 2016 00:32:12 +0000
Message-ID: <15694.c222569422@nixpkgs.nixlore.dev>
In-Reply-To: <15694@nixpkgs.nixlore.dev>
References: <15694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15694#issuecomment-222569422
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

man-db actually did build in Darwin in 42358f0cd02d48e88a79c86406820afb7bd4f24f but I think it broke when they upgraded gnulib (see http://git.savannah.gnu.org/cgit/man-db.git/commit/?id=9396caadc5dbb98f7a0932952be15cff8f3428d2)
