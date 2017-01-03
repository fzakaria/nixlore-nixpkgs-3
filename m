From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Z3 package can't find libz3.dylib at run-time on Darwin
Date: Tue, 03 Jan 2017 20:02:23 +0000
Message-ID: <16357.c270209723@nixpkgs.nixlore.dev>
In-Reply-To: <16357@nixpkgs.nixlore.dev>
References: <16357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16357#issuecomment-270209723
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I still have to look into that, that only patches the ghc dyld so I might just have to do the same for the test binary.
