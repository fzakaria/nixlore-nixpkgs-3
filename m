From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 22 Aug 2017 22:10:18 +0000
Message-ID: <8849.c324165983@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-324165983
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thread I linked mentioned registers being overwritten _by OSX_, for legacy reasons. That's not a thing to be fixed with a compiler update, because wine doesn't recompile (or otherwise emulate) windows binaries, it just links them up correctly and runs them natively.

The thread you linked doesn't mention running win64 apps sucessfully either. Can you try out the current version in homebrew with an actual win64 binary? e.g http://www.chip.de/downloads/Notepad2-64-Bit_48895401.html
