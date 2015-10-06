From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [emacs-24.5-mac-5.9] Error building on OS X El Capitan
Date: Tue, 06 Oct 2015 18:16:55 +0000
Message-ID: <9329.c145951968@nixpkgs.nixlore.dev>
In-Reply-To: <9329@nixpkgs.nixlore.dev>
References: <9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9329#issuecomment-145951968
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nuk9 I'm assuming you're building on OS X 10.11. In that case, you'll need to use a LLVM 3.7 toolchain, and that will rebuild everything until upstream makes it the default and starts building packages with it.

**edit:** Oh, if you're using that Gist then of course you're using LLVM 3.7. Anyway, point stands. If it's rebuilding everything then it's working as intended.
