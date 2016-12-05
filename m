From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp doesn't build on Darwin
Date: Mon, 05 Dec 2016 12:29:42 +0000
Message-ID: <20062.c264842315@nixpkgs.nixlore.dev>
In-Reply-To: <20062@nixpkgs.nixlore.dev>
References: <20062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20062#issuecomment-264842315
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can now reproduce this to the point where it dumps core. This is a longstanding problem that occurs not just on the Mac, and that is fixed in current development builds. Since the release 2.49 in Nix is the latest available and is from 2010, would it be acceptable to change the package to build a current development version? I'd gladly provide that.
